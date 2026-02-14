% function M = crossMatrix(N)
% % crossMatrix  生成题述交叉排列矩阵（返回字符串元胞数组）
% %              例如：M15 = crossMatrix(15);
% %                       M20 = crossMatrix(20);
% 
% % 预分配数值矩阵
% A  = zeros(N);    
% 
% for i = 1:N
%     for j = 1:N
%         L      = min(i,j) - 1;        % 当前所处“层”
%         offset = L * (2*N - L);       % 到该层为止已跳过的元素个数
%         
%         % 计算当前层中的相对序号
%         if i == j
%             base = 1;                           % 主对角线
%         elseif i <  j
%             base = 2*(j - i);                   % 对角线之上
%         else
%             base = 2*(i - j + 1) - 1;           % 对角线之下
%         end
%         
%         A(i,j) = offset + base;                 % 绝对序号（数值）
%     end
% end
% 
% % 将数值序号改写为符号 s1,s2,...
% M = arrayfun(@(x) sprintf('s%d',x), A, 'UniformOutput', false);
% end
% 
% M15 = [ ...
%     s1   s2   s4   s6   s8   s10  s12  s14  s16  s18  s20  s22  s24  s26  s28 ; ...
%     s3   s30  s31  s33  s35  s37  s39  s41  s43  s45  s47  s49  s51  s53  s55 ; ...
%     s5   s32  s57  s58  s60  s62  s64  s66  s68  s70  s72  s74  s76  s78  s80 ; ...
%     s7   s34  s59  s82  s83  s85  s87  s89  s91  s93  s95  s97  s99  s101 s103; ...
%     s9   s36  s61  s84  s105 s106 s108 s110 s112 s114 s116 s118 s120 s122 s124; ...
%     s11  s38  s63  s86  s107 s126 s127 s129 s131 s133 s135 s137 s139 s141 s143; ...
%     s13  s40  s65  s88  s109 s128 s145 s146 s148 s150 s152 s154 s156 s158 s160; ...
%     s15  s42  s67  s90  s111 s130 s147 s162 s163 s165 s167 s169 s171 s173 s175; ...
%     s17  s44  s69  s92  s113 s132 s149 s164 s177 s178 s180 s182 s184 s186 s188; ...
%     s19  s46  s71  s94  s115 s134 s151 s166 s179 s190 s191 s193 s195 s197 s199; ...
%     s21  s48  s73  s96  s117 s136 s153 s168 s181 s192 s201 s202 s204 s206 s208; ...
%     s23  s50  s75  s98  s119 s138 s155 s170 s183 s194 s203 s210 s211 s213 s215; ...
%     s25  s52  s77  s100 s121 s140 s157 s172 s185 s196 s205 s212 s217 s218 s220; ...
%     s27  s54  s79  s102 s123 s142 s159 s174 s187 s198 s207 s214 s219 s222 s223; ...
%     s29  s56  s81  s104 s125 s144 s161 s176 s189 s200 s209 s216 s221 s224 s225 ...
% ];
% 
% %syms s [1 400] real       % 生成符号 s1 … s400
% 
% M20 = [ ...
%     s1   s2   s4   s6   s8   s10  s12  s14  s16  s18  s20  s22  s24  s26  s28  s30  s32  s34  s36  s38 ; ...
%     s3   s40  s41  s43  s45  s47  s49  s51  s53  s55  s57  s59  s61  s63  s65  s67  s69  s71  s73  s75 ; ...
%     s5   s42  s77  s78  s80  s82  s84  s86  s88  s90  s92  s94  s96  s98  s100 s102 s104 s106 s108 s110; ...
%     s7   s44  s79  s112 s113 s115 s117 s119 s121 s123 s125 s127 s129 s131 s133 s135 s137 s139 s141 s143; ...
%     s9   s46  s81  s114 s145 s146 s148 s150 s152 s154 s156 s158 s160 s162 s164 s166 s168 s170 s172 s174; ...
%     s11  s48  s83  s116 s147 s176 s177 s179 s181 s183 s185 s187 s189 s191 s193 s195 s197 s199 s201 s203; ...
%     s13  s50  s85  s118 s149 s178 s205 s206 s208 s210 s212 s214 s216 s218 s220 s222 s224 s226 s228 s230; ...
%     s15  s52  s87  s120 s151 s180 s207 s232 s233 s235 s237 s239 s241 s243 s245 s247 s249 s251 s253 s255; ...
%     s17  s54  s89  s122 s153 s182 s209 s234 s257 s258 s260 s262 s264 s266 s268 s270 s272 s274 s276 s278; ...
%     s19  s56  s91  s124 s155 s184 s211 s236 s259 s280 s281 s283 s285 s287 s289 s291 s293 s295 s297 s299; ...
%     s21  s58  s93  s126 s157 s186 s213 s238 s261 s282 s301 s302 s304 s306 s308 s310 s312 s314 s316 s318; ...
%     s23  s60  s95  s128 s159 s188 s215 s240 s263 s284 s303 s320 s321 s323 s325 s327 s329 s331 s333 s335; ...
%     s25  s62  s97  s130 s161 s190 s217 s242 s265 s286 s305 s322 s337 s338 s340 s342 s344 s346 s348 s350; ...
%     s27  s64  s99  s132 s163 s192 s219 s244 s267 s288 s307 s324 s339 s352 s353 s355 s357 s359 s361 s363; ...
%     s29  s66  s101 s134 s165 s194 s221 s246 s269 s290 s309 s326 s341 s354 s365 s366 s368 s370 s372 s374; ...
%     s31  s68  s103 s136 s167 s196 s223 s248 s271 s292 s311 s328 s343 s356 s367 s376 s377 s379 s381 s383; ...
%     s33  s70  s105 s138 s169 s198 s225 s250 s273 s294 s313 s330 s345 s358 s369 s378 s385 s386 s388 s390; ...
%     s35  s72  s107 s140 s171 s200 s227 s252 s275 s296 s315 s332 s347 s360 s371 s380 s387 s392 s393 s395; ...
%     s37  s74  s109 s142 s173 s202 s229 s254 s277 s298 s317 s334 s349 s362 s373 s382 s389 s394 s397 s398; ...
%     s39  s76  s111 s144 s175 s204 s231 s256 s279 s300 s319 s336 s351 s364 s375 s384 s391 s396 s399 s400 ...
% ];


% % 设置随机数种子以便复现结果
% rng(1);
% 
% % 定义系统的维度
% m = 15;
% n = 15;
% 
% % 定义生成的密度矩阵数量
% num_density_matrices = 50;
% 
% % 初始化数组来存储每个密度矩阵的函数值
% lambda_16_values = zeros(num_density_matrices, 1);
% theta_16_values = zeros(num_density_matrices, 1);
% zeta_16_values = zeros(num_density_matrices, 1);
% eta_16_values = zeros(num_density_matrices, 1);
% P_16_values = zeros(num_density_matrices, 1);
% 
% for k = 1:num_density_matrices
%     % 初始化密度矩阵
%     rho = zeros(m*n, m*n);
% 
%     % 定义生成的纯态数量
%     num_pure_states = 5;
% 
%     for j = 1:num_pure_states
%         % 生成一个随机的复数矩阵
%         A = randn(m*n) + 1j*randn(m*n);
% 
%         % 对矩阵进行QR分解以获得一个随机的酉矩阵
%         [Q, ~] = qr(A);
% 
%         % 选择酉矩阵的前列向量作为纯态
%         psi = Q(:, 1);
% 
%         % 生成随机概率权重
%         p = rand();
% 
%         % 累加加权的纯态密度矩阵
%         rho = rho + p * (psi * ctranspose(psi));
%     end
% 
%     % 归一化密度矩阵
%     rho = rho / trace(rho);
% 
%     % 密度矩阵 rho 按行展开为行向量
%     rho_vector = transpose(rho(:));
% 
%     % 初始化关联矩阵
%     correlation_matrix = zeros(size(rho));
% 
%     % 计算关联矩阵的每个元素
%     for i = 1:size(rho,1)
%         for j = 1:size(rho,2)
%             unit_vector_i = zeros(1, size(rho,1));
%             unit_vector_i(i) = 1; % 第一个子系统单位正交基列向量
%             unit_vector_j = zeros(1, size(rho,2));
%             unit_vector_j(j) = 1; % 第二个子系统单位正交基列向量
% 
%             % 计算张量积结果
%             tensor_product = kron(unit_vector_i, unit_vector_j);
% 
%             % 计算关联矩阵的元素
%             correlation_matrix(i,j) = rho_vector * tensor_product(:);
%         end
%     end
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
%     % 将前225个奇异值赋值为 s1, s2, ..., s225
%     for i = 1:225
%         eval(['s' num2str(i) ' = singular_values_sorted(i);']);
%     end
% 
%     % 定义 M15 矩阵
%     M15 = [ ...
%         s1   s2   s4   s6   s8   s10  s12  s14  s16  s18  s20  s22  s24  s26  s28 ; ...
%         s3   s30  s31  s33  s35  s37  s39  s41  s43  s45  s47  s49  s51  s53  s55 ; ...
%         s5   s32  s57  s58  s60  s62  s64  s66  s68  s70  s72  s74  s76  s78  s80 ; ...
%         s7   s34  s59  s82  s83  s85  s87  s89  s91  s93  s95  s97  s99  s101 s103; ...
%         s9   s36  s61  s84  s105 s106 s108 s110 s112 s114 s116 s118 s120 s122 s124; ...
%         s11  s38  s63  s86  s107 s126 s127 s129 s131 s133 s135 s137 s139 s141 s143; ...
%         s13  s40  s65  s88  s109 s128 s145 s146 s148 s150 s152 s154 s156 s158 s160; ...
%         s15  s42  s67  s90  s111 s130 s147 s162 s163 s165 s167 s169 s171 s173 s175; ...
%         s17  s44  s69  s92  s113 s132 s149 s164 s177 s178 s180 s182 s184 s186 s188; ...
%         s19  s46  s71  s94  s115 s134 s151 s166 s179 s190 s191 s193 s195 s197 s199; ...
%         s21  s48  s73  s96  s117 s136 s153 s168 s181 s192 s201 s202 s204 s206 s208; ...
%         s23  s50  s75  s98  s119 s138 s155 s170 s183 s194 s203 s210 s211 s213 s215; ...
%         s25  s52  s77  s100 s121 s140 s157 s172 s185 s196 s205 s212 s217 s218 s220; ...
%         s27  s54  s79  s102 s123 s142 s159 s174 s187 s198 s207 s214 s219 s222 s223; ...
%         s29  s56  s81  s104 s125 s144 s161 s176 s189 s200 s209 s216 s221 s224 s225 ...
%     ];
% 
%     % 计算特征值
%     eigenvalues = eig(M15);
% 
%     % 找到最大特征值
%     max_eigenvalue = max(eigenvalues);
%     lambda_16 = max_eigenvalue;
% 
%     % theta_16 的计算表达式（假设您提供的表达式是正确的，如果有括号不匹配，请手动调整）
%     theta_16 = s1 + s2 + s4 + s6 + s8 + s10 + s12 + s14 + s16 + s18 + s20 + s22 + s24 + s26 + s28 - s225 * (1 - (2 * (s29 + s56 + s81 + s104 + s125 + s144 + s161 + s176 + s189 + s200 + s209 + s216 + s221 + s224) / (s1 + s2 + s4 + s6 + s8 + s10 + s12 + s14 + s16 + s18 + s20 + s22 + s24 + s26 + s28 - 2 * s225 + sqrt((s1 + s2 + s4 + s6 + s8 + s10 + s12 + s14 + s16 + s18 + s20 + s22 + s24 + s26 + s28)^2 - 4 * s225 * ((s1 + s2 + s4 + s6 + s8 + s10 + s12 + s14 + s16 + s18 + s20 + s22 + s24 + s26 + s28) - (s29 + s56 + s81 + s104 + s125 + s144 + s161 + s176 + s189 + s200 + s209 + s216 + s221 + s224 + s225))))));
% 
%     zeta_16 = s1 + s2 + s4 + s6 + s8 + s10 + s12 + s14 + s16 + s18 + s20 + s22 + s24 + s26 + s28 - s225 * (1 - sqrt((s29 + s56 + s81 + s104 + s125 + s144 + s161 + s176 + s189 + s200 + s209 + s216 + s221 + s224) / (s1 + s2 + s4 + s6 + s8 + s10 + s12 + s14 + s16 + s18 + s20 + s22 + s24 + s26 + s28 - s225)));
% 
%     eta_16 = s1 + s2 + s4 + s6 + s8 + s10 + s12 + s14 + s16 + s18 + s20 + s22 + s24 + s26 + s28 - s225 * (1 - sqrt((s29 + s56 + s81 + s104 + s125 + s144 + s161 + s176 + s189 + s200 + s209 + s216 + s221 + s224 + s225) / (s1 + s2 + s4 + s6 + s8 + s10 + s12 + s14 + s16 + s18 + s20 + s22 + s24 + s26 + s28)));
% 
%     P_16 = s1 + s2 + s4 + s6 + s8 + s10 + s12 + s14 + s16 + s18 + s20 + s22 + s24 + s26 + s28;
% 
%     % 存储函数值
%     lambda_16_values(k) = lambda_16;
%     theta_16_values(k) = theta_16;
%     zeta_16_values(k) = zeta_16;
%     eta_16_values(k) = eta_16;
%     P_16_values(k) = P_16;
% end
% 
% % 绘制图像 - 将五个函数放在一个图中比较
% figure;
% hold on;
% plot(1:num_density_matrices, lambda_16_values, 'b-o', 'DisplayName', 'lambda_16');
% plot(1:num_density_matrices, theta_16_values, 'r-o', 'DisplayName', 'theta_16');
% plot(1:num_density_matrices, zeta_16_values, 'g-o', 'DisplayName', 'zeta_16');
% plot(1:num_density_matrices, eta_16_values, 'c-o', 'DisplayName', 'eta_16');
% plot(1:num_density_matrices, P_16_values, 'm-o', 'DisplayName', 'P_16');
% hold off;
% 
% title('Comparison of Function Values');
% xlabel('k (Density Matrix Index)');
% ylabel('Value');
% legend('show');
% grid on;


% 设置随机数种子以便复现结果
rng(1);

% 定义系统的维度
m = 15;
n = 15;

% 定义生成的密度矩阵数量
num_density_matrices = 50;

% 初始化数组来存储每个密度矩阵的函数值
lambda_16_values = zeros(num_density_matrices, 1);
theta_16_values = zeros(num_density_matrices, 1);
%zeta_16_values = zeros(num_density_matrices, 1);
eta_16_values = zeros(num_density_matrices, 1);
P_16_values = zeros(num_density_matrices, 1);

for k = 1:num_density_matrices
    % 初始化密度矩阵
    rho = zeros(m*n, m*n);

    % 定义生成的纯态数量
    num_pure_states = 10000;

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
    rho_vector = transpose(rho(:));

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

    % 将前225个奇异值赋值为 s1, s2, ..., s225
    for i = 1:225
        eval(['s' num2str(i) ' = singular_values_sorted(i);']);
    end

    % 定义 M15 矩阵
    M15 = [ ...
        s1   s2   s4   s6   s8   s10  s12  s14  s16  s18  s20  s22  s24  s26  s28 ; ...
        s3   s30  s31  s33  s35  s37  s39  s41  s43  s45  s47  s49  s51  s53  s55 ; ...
        s5   s32  s57  s58  s60  s62  s64  s66  s68  s70  s72  s74  s76  s78  s80 ; ...
        s7   s34  s59  s82  s83  s85  s87  s89  s91  s93  s95  s97  s99  s101 s103; ...
        s9   s36  s61  s84  s105 s106 s108 s110 s112 s114 s116 s118 s120 s122 s124; ...
        s11  s38  s63  s86  s107 s126 s127 s129 s131 s133 s135 s137 s139 s141 s143; ...
        s13  s40  s65  s88  s109 s128 s145 s146 s148 s150 s152 s154 s156 s158 s160; ...
        s15  s42  s67  s90  s111 s130 s147 s162 s163 s165 s167 s169 s171 s173 s175; ...
        s17  s44  s69  s92  s113 s132 s149 s164 s177 s178 s180 s182 s184 s186 s188; ...
        s19  s46  s71  s94  s115 s134 s151 s166 s179 s190 s191 s193 s195 s197 s199; ...
        s21  s48  s73  s96  s117 s136 s153 s168 s181 s192 s201 s202 s204 s206 s208; ...
        s23  s50  s75  s98  s119 s138 s155 s170 s183 s194 s203 s210 s211 s213 s215; ...
        s25  s52  s77  s100 s121 s140 s157 s172 s185 s196 s205 s212 s217 s218 s220; ...
        s27  s54  s79  s102 s123 s142 s159 s174 s187 s198 s207 s214 s219 s222 s223; ...
        s29  s56  s81  s104 s125 s144 s161 s176 s189 s200 s209 s216 s221 s224 s225 ...
    ];

    % 计算特征值
    eigenvalues = eig(M15);
    P_16 = s1 + s2 + s4 + s6 + s8 + s10 + s12 + s14 + s16 + s18 + s20 + s22 + s24 + s26 + s28;
    p_16 = s29 + s56 + s81 + s104 + s125 + s144 + s161 + s176 + s189 + s200 + s209 + s216 + s221 + s224 + s225;


    % 找到最大特征值
    max_eigenvalue = max(eigenvalues);
    lambda_16 = max_eigenvalue;

    % theta_16, zeta_16, eta_16, P_16 的计算表达式
    theta_16 = P_16 - s225 * (1 - (2 * (p_16-s225) / (P_16 - 2 * s225 + sqrt((P_16)^2 - 4 * s225 * ((P_16) - (p_16))))));

    %zeta_16 = P_16 - s225 * (1 - sqrt((p_16-s225) / (P_16 - s225)));

    eta_16 = P_16 - s225 * (1 - sqrt((p_16) / (P_16)));

    P_16 = s1 + s2 + s4 + s6 + s8 + s10 + s12 + s14 + s16 + s18 + s20 + s22 + s24 + s26 + s28;

    % 存储函数值
    lambda_16_values(k) = lambda_16;
    theta_16_values(k) = theta_16;
    %zeta_16_values(k) = zeta_16;
    eta_16_values(k) = eta_16;
    P_16_values(k) = P_16;
end

% % 计算所有函数值的最小值和最大值以设置 y 轴范围
% all_values = [lambda_16_values; theta_16_values;  eta_16_values; P_16_values];
% y_min = min(all_values);
% y_max = max(all_values);
% 
% % 如果值范围很大，考虑使用对数刻度
% if y_max / y_min > 100
%     y_axis_scale = 'log';
% else
%     y_axis_scale = 'linear';
% end
% 
% % 绘制图像 - 将五个函数放在一个图中比较
% figure;
% hold on;
% plot(1:num_density_matrices, lambda_16_values, 'b-o', 'LineWidth', 1.5, 'MarkerSize', 6, 'DisplayName', '\lambda_{16}');
% plot(1:num_density_matrices, theta_16_values, 'r--^', 'LineWidth', 1.5, 'MarkerSize', 6, 'DisplayName', '\theta_{16}');
% %plot(1:num_density_matrices, zeta_16_values, 'g-.s', 'LineWidth', 1.5, 'MarkerSize', 6, 'DisplayName', '\zeta_{16}');
% plot(1:num_density_matrices, eta_16_values, 'c:*', 'LineWidth', 1.5, 'MarkerSize', 6, 'DisplayName', '\eta_{16}');
% plot(1:num_density_matrices, P_16_values, 'm-d', 'LineWidth', 1.5, 'MarkerSize', 6, 'DisplayName', 'P_{16}');
% hold off;
% 
% % 设置图形属性
% title('Optimal witness coefficient \lambda_{16} and related bounds', 'FontSize', 14, 'FontWeight', 'bold');
% xlabel('Density Matrix Index (k)', 'FontSize', 12);
% ylabel('Coefficient and Bounds Values', 'FontSize', 12);
% set(gca, 'YScale', y_axis_scale, 'FontSize', 10);
% if strcmp(y_axis_scale, 'linear')
%     %ylim([y_min - 0.05*abs(y_min), y_max + 0.05*abs(y_max)]); % 添加 5% 余量
%     y_min = min(dataCell{k});
%     y_max = max(dataCell{k});
% if y_max == y_min
%     ylim([y_min-1e-6, y_max+1e-6]);
%     else
%     ylim([y_min - 0.05*abs(y_min), y_max + 0.05*abs(y_max)]);
%     end
% end
% legend('show', 'Location', 'best', 'FontSize', 10);
% grid on;
% set(gca, 'GridLineStyle', '--');


figure;
hold on
plot(1:num_density_matrices, lambda_16_values, 'b-o', 'LineWidth', 1.5, ...
     'MarkerSize', 6, 'DisplayName', '\lambda_{16}');
plot(1:num_density_matrices, theta_16_values, 'r--^', 'LineWidth', 1.5, ...
     'MarkerSize', 6, 'DisplayName', '\theta_{16}');
plot(1:num_density_matrices, eta_16_values,   'c:*',  'LineWidth', 1.5, ...
     'MarkerSize', 6, 'DisplayName', '\eta_{16}');
plot(1:num_density_matrices, P_16_values,     'm-d',  'LineWidth', 1.5, ...
     'MarkerSize', 6, 'DisplayName', 'P_{16}');
hold off

%------------------------- 其余原有属性设置 -----------------------------
title('Optimal witness coefficient \lambda_{16} and related bounds', ...
      'FontSize',14,'FontWeight','bold');
xlabel('Density Matrix Index (k)','FontSize',12);
ylabel('Coefficient and Bounds Values','FontSize',12);
set(gca,'YScale',y_axis_scale,'FontSize',10);

% ……此处为你原来的 y-limit 判断代码……

%--------------- 主图例 + 右上角额外图例 ----------------
hMainLgd  = legend('show','Location','best','FontSize',10);
hExtraLgd = copyobj(hMainLgd,gcf);
set(hExtraLgd,'Units','normalized','Position',[0.73 0.77 0.20 0.18]);

grid on;  set(gca,'GridLineStyle','--');

%--------------- 压缩纵向间距 (任选其一) ----------------
% 方法 1：压缩坐标区高度
axPos = get(gca,'Position');  axPos(4) = axPos(4)*0.60;  set(gca,'Position',axPos);

% 方法 2（注释掉方法 1 时使用）：控制纵向纵横比
% set(gca,'PlotBoxAspectRatio',[1 0.30 1]);