% Leer la imagen
 img = imread('medusas.jpg');

% Convertir a escala de grises 
if size(img, 3) == 3
    img = rgb2gray(img);
end

% Obtener las dimensiones de la imagen
[rows, cols] = size(img);
num_pixels = rows * cols;

 r = 3.99;  % Parámetro del mapeo logístico
 x0 = 0.5; % 0.1 + 1e-16; % Valor inicial

% Generar la secuencia caótica
x = zeros(num_pixels, 1);
x(1) = x0;
for i = 2:num_pixels
    x(i) = r * x(i-1) * (1 - x(i-1));
end

% Crear un vector de índices de permutación
[~, permutation] = sort(x);

% Reordenar los píxeles de la imagen
img_vector = img(:);
permuted_img_vector = img_vector(permutation);

% Reconstruir la imagen permutada
permuted_img = reshape(permuted_img_vector, [rows, cols]);

% Mostrar la imagen original y la permutada
figure;
subplot(1, 3, 1);
imshow(img);
title('Imagen Original');

subplot(1, 3, 2);
imshow(permuted_img);
title('Imagen Permutada');


% ***** Aplicación  del proceso inverso *****
% Crear el vector de índices inversos para deshacer la permutación
permutacion_inversa = zeros(num_pixels, 1);
for i = 1:num_pixels
    permutacion_inversa(permutation(i)) = i;
end

% Aplicar la permutación inversa a la imagen
permuted_img_vector = permuted_img(:);
original_img_vector = permuted_img_vector(permutacion_inversa);

% Reconstruir la imagen original
img_original_recuperada = reshape(original_img_vector, [rows, cols]);

% Mostrar la imagen original recuperada
subplot(1, 3, 3);
imshow(img_original_recuperada);
title('Imagen Recuperada');