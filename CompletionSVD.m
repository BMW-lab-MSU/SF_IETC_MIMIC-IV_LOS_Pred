function [CompletedMatrix] = CompletionSVD(OriginalMatrix,observedEntries)

    % missingMask: Binary matrix indicating missing entries (1 for missing, 0 for observed)
    missingMask = isnan(OriginalMatrix);
    missingMask = double(missingMask);
    
    % Replace NaN values with column means for the purpose of SVD
    means = calculate_column_means(observedEntries);
    filledMatrix = fillNaNWithColumnMean(OriginalMatrix,means);

    % Perform Singular Value Decomposition
    [U, S, V] = svd(filledMatrix, 'econ');
    
    % Determine Rank (99% Threshold)
    TotalValue = sum(diag(S));
    RunningValue = 0;
    for i = 1:size(S,1)
        if RunningValue < 0.99 * TotalValue
            RunningValue = RunningValue + S(i,i);
        elseif RunningValue >= 0.99 * TotalValue
            rank = i;
            break;
        end
    end

    % Truncate to the desired rank
    Uk = U(:, 1:rank);
    Sk = S(1:rank, 1:rank);
    Vk = V(:, 1:rank);
    
    % Reconstruct the low-rank approximation
    lowRankApproximation = Uk * Sk * Vk';
    
    % Complete the matrix by replacing missing entries with the corresponding values from the low-rank approximation
    CompletedMatrix = OriginalMatrix;
    CompletedMatrix(missingMask == 1) = lowRankApproximation(missingMask == 1);

end

