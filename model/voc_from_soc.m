function Voc = voc_from_soc(s)
%VOC_FROM_SOC OCV polynomial stated below Fig. 3 in the paper.
sEval = min(max(s,0),1);
Voc = -1.9123 .* sEval.^2 + 3.6775 .* sEval + 2.4348;
end
