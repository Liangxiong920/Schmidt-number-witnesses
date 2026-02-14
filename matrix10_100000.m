% 设置随机数种子以便复现结果
rng(1);

% 定义系统的维度
m = 10;
n = 10;

% 定义生成的密度矩阵数量
num_density_matrices = 50;

% 初始化数组来存储每个密度矩阵的函数值
lambda_11_values = zeros(num_density_matrices, 1);
theta_11_values = zeros(num_density_matrices, 1);
eta_11_values = zeros(num_density_matrices, 1);
P_11_values = zeros(num_density_matrices, 1);

for k = 1:num_density_matrices
    % 初始化密度矩阵
    rho = zeros(m*n, m*n);

    % 定义生成的纯态数量
    num_pure_states = 100000;

     for j = 1:num_pure_states
        % 生成一个随机的复数矩阵
        A = randn(m*n) + 1j*randn(m*n);

        % 对矩阵进行QR分解以获得一个随机的酉矩阵
        [Q, ~] = qr(A);

        % 选择酉矩阵的前列向量作为纯态
        psi = Q(:, 1);

        % 生成随机概率权重
        p = rand();

        % 累加加权的纯态密度矩阵
        rho = rho + p * (psi * ctranspose(psi));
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

    % 计算奇异值分解
    [U, S, V] = svd(correlation_matrix);

    % 提取奇异值
    singular_values = diag(S);

    % 按降序排序奇异值
    [singular_values_sorted, idx] = sort(singular_values, 'descend');

    % 将前100个奇异值赋值为 s1, s2, ..., s100
    for i = 1:100
    eval(['s' num2str(i) ' = singular_values_sorted(i);']);
    end


%iato_values = zeros(num_density_matrices, 1); % 新增

% for k = 1:num_density_matrices
%     % ...生成rho和correlation_matrix的代码不变...
% 
%     % 计算奇异值分解
%     [U, S, V] = svd(correlation_matrix);
% 
%     % 提取奇异值
%     singular_values = diag(S);
% 
%     % 按降序排序奇异值
%     [singular_values_sorted, idx] = sort(singular_values, 'descend');
% 
% %     % 计算前100个奇异值的平方和再开根号
% %     iato = norm(singular_values_sorted(1:100));
% %     iato_values(k) = iato; % 保存结果
% 
%     % ...你原来的s1,s2,...s100赋值可以省略
% end

    % 矩阵M
     M10 =[s1 s2 s4 s6 s8 s10 s12 s14 s16 s18; 
      s3 s20 s21 s23 s25 s27 s29 s31 s33 s35; 
      s5 s22 s37 s38 s40 s42 s44 s46 s48 s50; 
      s7 s24 s39 s52 s53 s55 s57 s59 s61 s63; 
      s9 s26 s41 s54 s65 s66 s68 s70 s72 s74;
      s11 s28 s43 s56 s67 s76 s77 s79 s81 s83;
      s13 s30 s45 s58 s69 s78 s85 s86 s88 s90;
      s15 s32 s47 s60 s71 s80 s87 s92 s93 s95;
      s17 s34 s49 s62 s73 s82 s89 s94 s97 s98;
      s19 s36 s51 s64 s75 s84 s91 s96 s99 s100];

    % 计算特征值
    eigenvalues = eig(M10);

    % 找到最大特征值
    max_eigenvalue = max(eigenvalues);
    lambda_11 = max_eigenvalue;
    theta_11 = s1+s2+s4+s6+s8+s10+s12+s14+s16+s18-s100*(1-(2*(s19+s36+s51+s64+s75+s84+s91+s96+s99)/(s1+s2+s4+s6+s8+s10+s12+s14+s16+s18-2*s100+sqrt((s1+s2+s4+s6+s8+s10+s12+s14+s16+s18)^2-4*s100*((s1+s2+s4+s6+s8+s10+s12+s14+s16+s18)-(s19+s36+s51+s64+s75+s84+s91+s96+s99+s100))))));
    %zeta_11 = s1+s2+s4+s6+s8+s10+s12+s14+s16+s18-s100*(1-sqrt((s19+s36+s51+s64+s75+s84+s91+s96+s99)/(s1+s2+s4+s6+s8+s10+s12+s14+s16+s18-s100)));
    eta_11 = s1+s2+s4+s6+s8+s10+s12+s14+s16+s18-s100*(1-sqrt((s19+s36+s51+s64+s75+s84+s91+s96+s99+s100)/(s1+s2+s4+s6+s8+s10+s12+s14+s16+s18)));
    P_11 = s1+s2+s4+s6+s8+s10+s12+s14+s16+s18;

    % 存储函数值
    lambda_11_values(k) = lambda_11;
    theta_11_values(k) = theta_11;
    %zeta_11_values(k) = zeta_11;
    eta_11_values(k) = eta_11;
    P_11_values(k) = P_11;
end

% %绘制函数值1
% figure;
% plot(1:num_density_matrices, lambda_11_values, 'o-', 'DisplayName', '\lambda_11');
% hold on;
% plot(1:num_density_matrices, theta_11_values, 'x-', 'DisplayName', '\theta_11');
% %plot(1:num_density_matrices, zeta_6_values, 's-', 'DisplayName', '\zeta_6');
% plot(1:num_density_matrices, eta_11_values, 'd-', 'DisplayName', '\eta_11');
% plot(1:num_density_matrices, P_11_values, '*-', 'DisplayName', 'P_11');
% xlabel('Density Matrix Index');
% ylabel('Function Value');
% title('Function Values for Random Density Matrices');
% legend show;
% grid on;

% % 绘制函数值2
% figure;
% plot(1:num_density_matrices, lambda_11_values, 'o-', 'LineWidth', 1.5, 'MarkerSize', 11, 'DisplayName', '\lambda_11', 'Color', [0 0.4470 0.7410]);
% hold on;
% plot(1:num_density_matrices, theta_11_values, 'x--', 'LineWidth', 1.5, 'MarkerSize', 11, 'DisplayName', '\theta_11', 'Color', [0.8500 0.3250 0.0980]);
% plot(1:num_density_matrices, zeta_11_values, 's-.', 'LineWidth', 1.5, 'MarkerSize', 11, 'DisplayName', '\zeta_11', 'Color', [0.9290 0.6940 0.1250]);
% plot(1:num_density_matrices, eta_11_values, 'd:', 'LineWidth', 1.5, 'MarkerSize', 11, 'DisplayName', '\eta_11', 'Color', [0.4940 0.1840 0.5560]);
% plot(1:num_density_matrices, P_11_values, '*-', 'LineWidth', 1.5, 'MarkerSize', 11, 'DisplayName', 'P_11', 'Color', [0.4660 0.6740 0.1880]);
% xlabel('Density Matrix Index');
% ylabel('Function Value');
% title('Function Values for Random Density Matrices');
% legend show;
% grid on;

% 绘制函数值3
figure;
plot(1:num_density_matrices, lambda_11_values, 'o-', 'LineWidth', 1.5, 'MarkerSize', 11, 'DisplayName', '\lambda_{11}', 'Color', [0 0.4470 0.7410]);
hold on;
plot(1:num_density_matrices, theta_11_values, 'x--', 'LineWidth', 1.5, 'MarkerSize', 11, 'DisplayName', '\theta_{11}', 'Color', [0.8500 0.3250 0.0980]);
%plot(1:num_density_matrices, zeta_11_values, 's-.', 'LineWidth', 1.5, 'MarkerSize', 11, 'DisplayName', '\zeta_{11}', 'Color', [0.9290 0.6940 0.1250]);
plot(1:num_density_matrices, eta_11_values, 'd:', 'LineWidth', 1.5, 'MarkerSize', 11, 'DisplayName', '\eta_{11}', 'Color', [0.4940 0.1840 0.5560]);
plot(1:num_density_matrices, P_11_values, '*-', 'LineWidth', 1.5, 'MarkerSize', 11, 'DisplayName', 'P_{11}', 'Color', [0.4660 0.6740 0.1880]);
% Plot iota_5
%plot(1:num_density_matrices, iota_values, 'v-.', 'LineWidth', 1.5, 'MarkerSize', 5, 'DisplayName', '\iota_5', 'Color', [0.3010 0.7450 0.9330]);
xlabel('Density Matrix Index');
ylabel('Coefficient and Bounds Values');
title('The optimal witnesses coefficients \lambda_{11} and upper bounds');
legend show;
grid on;

% % 设置纵坐标范围和刻度
% ylim([min([theta_11_values; zeta_11_values; eta_11_values; P_11_values]) - 0.1, max([theta_11_values; zeta_11_values; eta_11_values; P_11_values]) + 0.1]);
% yticks(linspace(min([theta_11_values; zeta_11_values; eta_11_values; P_11_values]) - 0.1, max([theta_11_values; zeta_11_values; eta_11_values; P_11_values]) + 0.1, 10));
% 
% 
% % 计算所有函数值的最小值和最大值
% min_value = min([theta_11_values; zeta_11_values; eta_11_values; P_11_values]);
% max_value = max([theta_11_values; zeta_11_values; eta_11_values; P_11_values]);
% 
% % 设置更小的纵坐标范围和更密集的刻度
% ylim([min_value - 0.05, max_value + 0.05]);
% yticks(linspace(min_value - 0.05, max_value + 0.05, 20));

% figure;
% hold on
% plot(1:num_density_matrices, lambda_11_values, 'b-o', 'LineWidth', 1.5, ...
%      'MarkerSize', 6, 'DisplayName', '\lambda_{11}');
% plot(1:num_density_matrices, theta_11_values, 'r--^', 'LineWidth', 1.5, ...
%      'MarkerSize', 6, 'DisplayName', '\theta_{11}');
% plot(1:num_density_matrices, eta_11_values,   'c:*',  'LineWidth', 1.5, ...
%      'MarkerSize', 6, 'DisplayName', '\eta_{11}');
% plot(1:num_density_matrices, P_11_values,     'm-d',  'LineWidth', 1.5, ...
%      'MarkerSize', 6, 'DisplayName', 'P_{11}');
% hold off
% 
% %------------------------- 其余原有属性设置 -----------------------------
% title('Optimal witness coefficient \lambda_{11} and related bounds', ...
%       'FontSize',14,'FontWeight','bold');
% xlabel('Density Matrix Index (k)','FontSize',12);
% ylabel('Coefficient and Bounds Values','FontSize',12);
% set(gca,'YScale',y_axis_scale,'FontSize',10);
% 
% % ……此处为你原来的 y-limit 判断代码……
% 
% %--------------- 主图例 + 右上角额外图例 ----------------
% hMainLgd  = legend('show','Location','best','FontSize',10);
% hExtraLgd = copyobj(hMainLgd,gcf);
% set(hExtraLgd,'Units','normalized','Position',[0.73 0.77 0.20 0.18]);
% 
% grid on;  set(gca,'GridLineStyle','--');
% 
% %--------------- 压缩纵向间距 (任选其一) ----------------
% % 方法 1：压缩坐标区高度
% axPos = get(gca,'Position');  axPos(4) = axPos(4)*0.60;  set(gca,'Position',axPos);

% % 生成一个随机的100阶方阵
% correlation_matrix = randn(100);
% 
% % 计算奇异值分解
% [U, S, V] = svd(correlation_matrix);
% 
% % 提取奇异值
% singular_values = diag(S);
% 
% % 按降序排序奇异值
% [singular_values_sorted, idx] = sort(singular_values, 'descend');
% 
% % 将前100个奇异值赋值为 s1, s2, ..., s100
% for i = 1:100
%     eval(['s' num2str(i) ' = singular_values_sorted(i);']);
% end
