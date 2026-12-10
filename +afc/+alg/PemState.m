classdef PemState < handle

    properties
        order
        arOrder
        arPeriod
        ar
        yw
        dw
        err
    end

    methods
        function obj = PemState(p, n)
            obj.order    = p.order;
            obj.arOrder  = p.arOrder;
            obj.arPeriod = p.arPeriod;
            obj.ar       = zeros(p.arOrder + 1, 1);
            obj.ar(1)    = 1;
            obj.yw = zeros(n, 1);
            obj.dw = zeros(n, 1);
            obj.err = zeros(1, n);
        end

        function [dwNow, ywNow] = whiten(obj, i, ywin, dwin)
            obj.dw(i) = obj.ar' * dwin;
            obj.yw(i) = obj.ar' * ywin;
            dwNow = obj.dw(i);
            ywNow = obj.yw(i);
        end

        function win = window(obj, i)
            win = obj.yw(i : -1 : i - obj.order + 1);
        end

        function record(obj, i, e)
            obj.err(i) = e;
        end

        function refreshAR(obj, i)
            if mod(i, obj.arPeriod) ~= 0
                return
            end
            [rx, lg] = xcorr(obj.err, 'biased');
            rx(lg < 0) = [];
            obj.ar = levinson(rx, obj.arOrder)';
        end
    end
end
