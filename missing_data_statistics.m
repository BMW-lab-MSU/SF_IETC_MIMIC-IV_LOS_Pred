% Need x_test and race_test.

rownans = sum(isnan(x_test'))';
rownans(rownans>=1) = 1;

% 0 = White
% 1 = Asian
% 2 = Black
% 3 = Hispanic
% 4 = Other
% 5 = Unknown

nan_white = sum(rownans(race_test==0));
nan_asian = sum(rownans(race_test==1));
nan_black = sum(rownans(race_test==2));
nan_hispanic = sum(rownans(race_test==3));
nan_other = sum(rownans(race_test==4));
nan_unknown = sum(rownans(race_test==5));
nan_all = sum(rownans);

pct_nan_white = nan_white/sum(race_test==0);
pct_nan_asian = nan_asian/sum(race_test==1);
pct_nan_black = nan_black/sum(race_test==2);
pct_nan_hispanic = nan_hispanic/sum(race_test==3);
pct_nan_other = nan_other/sum(race_test==4);
pct_nan_unknown = nan_unknown/sum(race_test==5);
pct_nan_all = nan_all/length(race_test);

table_row = [pct_nan_asian, pct_nan_black, pct_nan_hispanic, pct_nan_other, pct_nan_unknown, pct_nan_white, pct_nan_all]