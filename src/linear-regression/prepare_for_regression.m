function [FeatureMatrix] = prepare_for_regression(InitialMatrix)
mat=InitialMatrix;
[rows,col]=size(mat);
for i =1 :rows
  result=[];
  v=mat(i,:);
  %creem noua matrice in result
  for j=1:col
    num_check=str2double(v(j));
    if ~isnan(num_check)
      result=[result,num_check];
    elseif strcmp(v(j),'no')
      result = [result,0];
    elseif strcmp(v(j),'yes')
      result = [result,1];
    elseif strcmp(v(j),'semi-furnished')
      result = [result,1,0];
       elseif strcmp(v(j),'unfurnished')
      result = [result,0,1];
       elseif strcmp(v(j),'furnished')
      result = [result,0,0];
    endif
  endfor

  FeatureMatrix(i,:)=result;
end
end
