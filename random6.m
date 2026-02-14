% 设置随机数种子以便复现结果
rng(1);

% 定义系统的维度
m = 5;
n = 5;

% 定义生成的密度矩阵数量
num_density_matrices = 50;

% 初始化数组来存储每个密度矩阵的函数值
lambda_6_values = zeros(num_density_matrices, 1);
theta_6_values = zeros(num_density_matrices, 1);
zeta_6_values = zeros(num_density_matrices, 1);
eta_6_values = zeros(num_density_matrices, 1);
P_6_values = zeros(num_density_matrices, 1);

for k = 1:num_density_matrices
    % 初始化密度矩阵
    rho = zeros(m*n, m*n);

    % 定义生成的纯态数量
    num_pure_states = 100000;

    for j = 1:num_pure_states
        % 生成一个随机的复数矩阵
        A = randn(m*n) + 1i*randn(m*n);

        % 对矩阵进行QR分解以获得一个随机的酉矩阵
        [Q, ~] = qr(A);

        % 选择酉矩阵的前列向量作为纯态
        psi = Q(:, 1);

        % 生成随机概率权重
        p = rand();

        % 累加加权的纯态密度矩阵
        rho = rho + p * (psi * psi');
    end

    % 归一化密度矩阵
    rho = rho / trace(rho);

    % 密度矩阵 rho 按行展开为行向量
    rho_vector = rho(:).';

    % 初始化关联矩阵
    correlation_matrix = zeros(size(rho));

    % 计算关联矩阵的每个元素
    for i = 1:size(rho,1)
        for j = 1:size(rho,2)
            unit_vector_i = zeros(1, size(rho,1));
            unit_vector_i(i) = 1; % 第一个子系统单位正交基列向量
            unit_vector_j = zeros(1, size(rho,2));
            unit_vector_j(j) = 1; % 第二个子系统单位正交基列向量

            % 计算张量积结果
            tensor_product = kron(unit_vector_i, unit_vector_j);

            % 计算关联矩阵的元素
            correlation_matrix(i,j) = rho_vector * tensor_product(:);
        end
    end

    % 计算奇异值
    singular_values = svd(correlation_matrix);

    % 将奇异值从大到小排列
    sorted_singular_values = sort(singular_values, 'descend');
    s1=sorted_singular_values(1); s2=sorted_singular_values(2); s3=sorted_singular_values(3); s4=sorted_singular_values(4);
    s5=sorted_singular_values(5); s6=sorted_singular_values(6); s7=sorted_singular_values(7); s8=sorted_singular_values(8);
    s9=sorted_singular_values(9); s10=sorted_singular_values(10); s11=sorted_singular_values(11); s12=sorted_singular_values(12);
    s13=sorted_singular_values(13); s14=sorted_singular_values(14); s15=sorted_singular_values(15); s16=sorted_singular_values(16);
    s17=sorted_singular_values(17); s18=sorted_singular_values(18); s19=sorted_singular_values(19); s20=sorted_singular_values(20);
    s21=sorted_singular_values(21); s22=sorted_singular_values(22); s23=sorted_singular_values(23); s24=sorted_singular_values(24);
    s25=sorted_singular_values(25);

    % 矩阵M
    M = [s1 s2 s4 s6 s8; s3 s10 s11 s13 s15; s5 s12 s17 s18 s20; s7 s14 s19 s22 s23; s9 s16 s21 s24 s25];

    % 计算特征值
    eigenvalues = eig(M);

    % 找到最大特征值
    max_eigenvalue = max(eigenvalues);
    lambda_6 = max_eigenvalue;
    theta_6 = s1+s2+s4+s6+s8-s25*(1-(2*(s9+s16+s21+s24)/(s1+s2+s4+s6+s8-2*s25+sqrt((s1+s2+s4+s6+s8)^2-4*s25*((s1+s2+s4+s6+s8)-(s9+s16+s21+s24+s25))))));
    zeta_6 = s1+s2+s4+s6+s8-s25*(1-sqrt((s9+s16+s21+s24)/(s1+s2+s4+s6+s8-s25)));
    eta_6 = s1+s2+s4+s6+s8-s25*(1-sqrt((s9+s16+s21+s24+s25)/(s1+s2+s4+s6+s8)));
    P_6 = s1+s2+s4+s6+s8;

    % 存储函数值
    lambda_6_values(k) = lambda_6;
    theta_6_values(k) = theta_6;
    zeta_6_values(k) = zeta_6;
    eta_6_values(k) = eta_6;
    P_6_values(k) = P_6;
end

% %绘制函数值1
% figure;
% plot(1:num_density_matrices, lambda_6_values, 'o-', 'DisplayName', '\lambda_6');
% hold on;
% plot(1:num_density_matrices, theta_6_values, 'x-', 'DisplayName', '\theta_6');
% plot(1:num_density_matrices, zeta_6_values, 's-', 'DisplayName', '\zeta_6');
% plot(1:num_density_matrices, eta_6_values, 'd-', 'DisplayName', '\eta_6');
% plot(1:num_density_matrices, P_6_values, '*-', 'DisplayName', 'P_6');
% xlabel('Density Matrix Index');
% ylabel('Function Value');
% title('Function Values for Random Density Matrices');
% legend show;
% grid on;

% 绘制函数值2
figure;
plot(1:num_density_matrices, lambda_6_values, 'o-', 'LineWidth', 1.5, 'MarkerSize', 6, 'DisplayName', '\lambda_6', 'Color', [0 0.4470 0.7410]);
hold on;
plot(1:num_density_matrices, theta_6_values, 'x--', 'LineWidth', 1.5, 'MarkerSize', 6, 'DisplayName', '\theta_6', 'Color', [0.8500 0.3250 0.0980]);
plot(1:num_density_matrices, zeta_6_values, 's-.', 'LineWidth', 1.5, 'MarkerSize', 6, 'DisplayName', '\zeta_6', 'Color', [0.9290 0.6940 0.1250]);
plot(1:num_density_matrices, eta_6_values, 'd:', 'LineWidth', 1.5, 'MarkerSize', 6, 'DisplayName', '\eta_6', 'Color', [0.4940 0.1840 0.5560]);
plot(1:num_density_matrices, P_6_values, '*-', 'LineWidth', 1.5, 'MarkerSize', 6, 'DisplayName', 'P_6', 'Color', [0.4660 0.6740 0.1880]);
xlabel('Density Matrix Index');
ylabel('Coefficient and Bounds Values');
title('The optimal witnesses coefficient \lambda_{6} and upper bounds');
legend show;
grid on;

% % 绘制函数值3
% figure;
% plot(1:num_density_matrices, lambda_6_values, 'o-', 'LineWidth', 1.5, 'MarkerSize', 6, 'DisplayName', '\lambda_6', 'Color', [0 0.4470 0.7410]);
% hold on;
% plot(1:num_density_matrices, theta_6_values, 'x--', 'LineWidth', 1.5, 'MarkerSize', 6, 'DisplayName', '\theta_6', 'Color', [0.8500 0.3250 0.0980]);
% plot(1:num_density_matrices, zeta_6_values, 's-.', 'LineWidth', 1.5, 'MarkerSize', 6, 'DisplayName', '\zeta_6', 'Color', [0.9290 0.6940 0.1250]);
% plot(1:num_density_matrices, eta_6_values, 'd:', 'LineWidth', 1.5, 'MarkerSize', 6, 'DisplayName', '\eta_6', 'Color', [0.4940 0.1840 0.5560]);
% plot(1:num_density_matrices, P_6_values, '*-', 'LineWidth', 1.5, 'MarkerSize', 6, 'DisplayName', 'P_6', 'Color', [0.4660 0.6740 0.1880]);
% xlabel('Density Matrix Index');
% ylabel('Function Value');
% title('Function Values for Random Density Matrices');
% legend show;
% grid on;

% % 设置纵坐标范围和刻度
% ylim([min([theta_6_values; zeta_6_values; eta_6_values; P_6_values]) - 0.1, max([theta_6_values; zeta_6_values; eta_6_values; P_6_values]) + 0.1]);
% yticks(linspace(min([theta_6_values; zeta_6_values; eta_6_values; P_6_values]) - 0.1, max([theta_6_values; zeta_6_values; eta_6_values; P_6_values]) + 0.1, 10));

% %绘制函数值4
% figure;
% plot(1:num_density_matrices, lambda_6_values, 'o-', 'LineWidth', 1.5, 'MarkerSize', 6, 'DisplayName', '\lambda_6', 'Color', [0 0.4470 0.7410]);
% hold on;
% plot(1:num_density_matrices, theta_6_values, 'x--', 'LineWidth', 1.5, 'MarkerSize', 6, 'DisplayName', '\theta_6', 'Color', [0.8500 0.3250 0.0980]);
% plot(1:num_density_matrices, zeta_6_values, 's-.', 'LineWidth', 1.5, 'MarkerSize', 6, 'DisplayName', '\zeta_6', 'Color', [0.9290 0.6940 0.1250]);
% plot(1:num_density_matrices, eta_6_values, 'd:', 'LineWidth', 1.5, 'MarkerSize', 6, 'DisplayName', '\eta_6', 'Color', [0.4940 0.1840 0.5560]);
% plot(1:num_density_matrices, P_6_values, '*-', 'LineWidth', 1.5, 'MarkerSize', 6, 'DisplayName', 'P_6', 'Color', [0.4660 0.6740 0.1880]);
% xlabel('Density Matrix Index');
% ylabel('Function Value');
% title('Function Values for Random Density Matrices');
% legend show;
% grid on;

% % 计算所有函数值的最小值和最大值
% min_value = min([theta_6_values; zeta_6_values; eta_6_values; P_6_values]);
% max_value = max([theta_6_values; zeta_6_values; eta_6_values; P_6_values]);
% 
% % 设置更小的纵坐标范围和更密集的刻度
% ylim([min_value - 0.05, max_value + 0.05]);
% yticks(linspace(min_value - 0.05, max_value + 0.05, 20));

% % 绘制函数值5
% figure;
% plot(1:num_density_matrices, lambda_6_values, 'o', 'LineWidth', 1, 'MarkerSize', 4, 'DisplayName', '\lambda_6', 'Color', [0 0.4470 0.7410]);
% hold on;
% plot(1:num_density_matrices, theta_6_values, 'x', 'LineWidth', 1, 'MarkerSize', 4, 'DisplayName', '\theta_6', 'Color', [0.8500 0.3250 0.0980]);
% plot(1:num_density_matrices, zeta_6_values, 's', 'LineWidth', 1, 'MarkerSize', 4, 'DisplayName', '\zeta_6', 'Color', [0.9290 0.6940 0.1250]);
% plot(1:num_density_matrices, eta_6_values, 'd', 'LineWidth', 1, 'MarkerSize', 4, 'DisplayName', '\eta_6', 'Color', [0.4940 0.1840 0.5560]);
% plot(1:num_density_matrices, P_6_values, '*', 'LineWidth', 1, 'MarkerSize', 4, 'DisplayName', 'P_6', 'Color', [0.4660 0.6740 0.1880]);
% xlabel('Density Matrix Index');
% ylabel('Function Value');
% title('Function Values for Random Density Matrices');
% legend show;
% grid on;
% 
% % 计算所有函数值的最小值和最大值
% min_value = min([theta_6_values; zeta_6_values; eta_6_values; P_6_values]);
% max_value = max([theta_6_values; zeta_6_values; eta_6_values; P_6_values]);
% 
% % 设置更小的纵坐标范围和更密集的刻度
% ylim([min_value - 0.05, max_value + 0.05]);
% yticks(linspace(min_value - 0.05, max_value + 0.05, 20));