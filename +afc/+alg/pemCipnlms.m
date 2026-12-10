classdef pemCipnlms < handle

    properties
        order
        alpha0
        alpha1
        beta
        Delta
        p
        gamma
        W0
        W1
        Weq
        pem0
        pem1
    end

    methods
        function obj = pemCipnlms(p, n)
            obj.order  = p.order;
            obj.alpha0 = p.alpha0;
            obj.alpha1 = p.alpha1;
            obj.beta   = p.beta;
            obj.Delta  = p.Delta;
            obj.p      = p.p;
            obj.gamma  = p.gamma;
            obj.W0  = zeros(p.order, 1);
            obj.W1  = zeros(p.order, 1);
            obj.Weq = zeros(p.order, 1);
            obj.pem0 = afc.alg.PemState(p, n);
            obj.pem1 = afc.alg.PemState(p, n);
        end

        function [out, e] = advance(obj, c)
            out  = obj.Weq' * c.x;
            out0 = obj.W0' * c.x;
            out1 = obj.W1' * c.x;

            [dw0, yw0] = obj.pem0.whiten(c.i, c.ywin, c.dwin);
            [dw1, yw1] = obj.pem1.whiten(c.i, c.ywin, c.dwin);
            yw0Win = obj.pem0.window(c.i);
            yw1Win = obj.pem1.window(c.i);

            ew0 = dw0 - obj.W0' * yw0Win;
            ew1 = dw1 - obj.W1' * yw1Win;

            e0 = c.f - out0;
            e1 = c.d - out1;
            e  = c.f - out;

            obj.pem0.record(c.i, e0);
            obj.pem1.record(c.i, e1);

            G = obj.proportion();

            obj.pem0.refreshAR(c.i);
            obj.pem1.refreshAR(c.i);

            mu0 = obj.alpha0 / (obj.beta + yw0Win' * (G .* yw0Win));
            mu1 = obj.alpha1 / (obj.beta + yw1Win' * (G .* yw1Win));

            obj.W0 = obj.W0 + mu0 * ew0 * (G .* yw0Win);
            obj.W1 = obj.W1 + mu1 * ew1 * (G .* yw1Win);
            obj.Weq = obj.Delta * (obj.W0 - obj.W1) + obj.W1;
        end

        function w = weights(obj)
            w = obj.Weq;
        end
    end

    methods (Access = protected)
        function G = proportion(obj)
            G = (1 + obj.p) * abs(obj.Weq) / ...
                (2 * norm(obj.Weq, 1) + obj.gamma) + (1 - obj.p) / (2 * obj.order);
        end
    end
end
