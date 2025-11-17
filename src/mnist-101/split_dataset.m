function [X_train, y_train, X_test, y_test] = split_dataset(X, y, percent)
  % X -> the loaded dataset with all training examples
  % y -> the corresponding labels
  % percent -> fraction of training examples to be put in training dataset

  % X_[train|test] -> the datasets for training and test respectively
  % y_[train|test] -> the corresponding labels

  % Example: [X, y] has 1000 training examples with labels and percent = 0.85
  %           -> X_train will have 850 examples
  %           -> X_test will have the other 150 examples
    [m,n] = size(X);
    %creem vector cu indici raandom
    v_index = randperm(m);
    %rearanjam X si y
    X_new = X(v_index, :);
    X=X_new;
    y = y(v_index, :);
    %vedem cate nr merg in train
    nr = round(percent * m);
    %punem in train numerele
    X_train = X(1:nr, :);
    y_train = y(1:nr, :);
    %punem restul de nr in test
    X_test = X(nr+1:end, :);
    y_test = y(nr+1:end, :);


end
