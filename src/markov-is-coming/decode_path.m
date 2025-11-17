function [decoded_path] = decode_path(path, lines, cols)
    matrix_stari = reshape(1:(lines * cols), lines, cols)';
%cream matrixul de stari din nou pt a putea extrage indicii
    if lines ~= cols
        matrix_stari = reshape(matrix_stari', cols, lines);
        matrix_stari = matrix_stari';
    end
    %nu consideram si ultimul element din path adica starea
    %de win pt ca nu il vom gasi in matrice
    lp = length(path)-1;
    %gasim starea in matrice si salvam indicii in decoded_path
    for i = 1:lp
        [row, column] = find(matrix_stari == path(i));
        decoded_path(i,:) = [row,column];

    end

end

