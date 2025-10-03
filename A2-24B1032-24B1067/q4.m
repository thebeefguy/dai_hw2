im=double(imread('T1.jpg'));
im2=double(imread('T2.jpg'));

x_axis = -10:10;
qmi=[];

im2v2= 255 - im; 
imsquared = im .^ 2;
im2v3 = 255*(imsquared/max(imsquared(:))) + 1;

for s = -10:10
    im2s=zeros(532, 460);
    mask=false(532, 460);
    if s>=0
        im2s(:, s+1:460)=im2(:, 1:460-s);
        mask(:, s+1:460)= true;
    else
        im2s(:, 1:460+s)=im2(:, 1-s:460);
        mask(:, 1:460+s) = true;
    end

    masked_im2s = im2s(mask);
    im2f = masked_im2s(:);
    masked_im1 = im(mask);
    im1f = masked_im1(:);
    p(s+11) = corrCoeff(im1f, im2f);
    joint = joint_hist(im1f, im2f);
    p1 = sum(joint, 2);
    p2 = sum(joint, 1);
    p12 = p1*p2;
    new=(joint - p12).^2;
    qmi(s+11) = sum(new(:));
    ratio = joint ./ p12;
    valid = joint>0;
    mi(s+11) = sum(joint(valid) .* log(ratio(valid)));


end

plot(x_axis, qmi);
figure;
plot(x_axis, p);
figure;
plot(x_axis, mi);
figure;

for s = -10:10
    im2s=zeros(532, 460);
    mask=false(532, 460);
    if s>=0
        im2s(:, s+1:460)=im2v2(:, 1:460-s);
        mask(:, s+1:460)= true;
    else
        im2s(:, 1:460+s)=im2v2(:, 1-s:460);
        mask(:, 1:460+s) = true;
    end

    masked_im2s = im2s(mask);
    im2f = masked_im2s(:);
    masked_im1 = im(mask);
    im1f = masked_im1(:);
    p(s+11) = corrCoeff(im1f, im2f);
    joint = joint_hist(im1f, im2f);
    p1 = sum(joint, 2);
    p2 = sum(joint, 1);
    p12 = p1*p2;
    new=(joint - p12).^2;
    qmi(s+11) = sum(new(:));
    ratio = joint ./ p12;
    valid = joint>0;
    mi(s+11) = sum(joint(valid) .* log(ratio(valid)));


end

plot(x_axis, qmi);
figure;
plot(x_axis, p);
figure;
plot(x_axis, mi);
figure;


for s = -10:10
    im2s=zeros(532, 460);
    mask=false(532, 460);
    if s>=0
        im2s(:, s+1:460)=im2v3(:, 1:460-s);
        mask(:, s+1:460)= true;
    else
        im2s(:, 1:460+s)=im2v3(:, 1-s:460);
        mask(:, 1:460+s) = true;
    end

    masked_im2s = im2s(mask);
    im2f = masked_im2s(:);
    masked_im1 = im(mask);
    im1f = masked_im1(:);
    p(s+11) = corrCoeff(im1f, im2f);
    joint = joint_hist(im1f, im2f);
    p1 = sum(joint, 2);
    p2 = sum(joint, 1);
    p12 = p1*p2;
    new=(joint - p12).^2;
    qmi(s+11) = sum(new(:));
    ratio = joint ./ p12;
    valid = joint>0;
    mi(s+11) = sum(joint(valid) .* log(ratio(valid)));


end

plot(x_axis, qmi);
figure;
plot(x_axis, p);
figure;
plot(x_axis, mi);
figure;

function [im2_shifted, mask] = shift(im2)
    im2_shifted=zeros(532, 460);
    mask=false(532, 460);
    if s>=0
        im2_shifted(:, s+1:460)=im2(:, 1:460-s);
        mask(:, s+1:460)= true;
    else
        im2_shifted(:, 1:460-s)=im2(:, s+1:460);
        mask(:, 1:460-s) = true;
    end
end

function p = corrCoeff(im1f, im2f)
    p = corr(im1f, im2f);
end


function P = joint_hist(im1f, im2f)
    
    xb = floor(im1f / 10) + 1;
    yb = floor(im2f / 10) + 1;
    
    P = zeros(26, 26);

    N = length(xb);
    for i = 1:N
        P(xb(i), yb(i)) = P(xb(i), yb(i)) + 1;
    end

    P = P / sum(P(:));
end