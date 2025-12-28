syms x y z

% Define equations
eq1 = 3*x - 4*y + 2*z == -9;
eq2 = -4*x + 4*y + 10*z == 32;
eq3 = -x + 2*y - 7*z == -7;

% Convert equations to matrix form AX = B
[A, B] = equationsToMatrix([eq1, eq2, eq3], [x, y, z]);

% Row Reduced Echelon Form
R = rref([A B])

% Solve using linear solver
X = linsolve(A, B)

% Plot the solution point
figure
grid on
hold on
plot3(X(1), X(2), X(3), 'ro', 'MarkerSize', 10, 'MarkerFaceColor', 'r')

xlabel('X')
ylabel('Y')
zlabel('Z')
title('Solution of the Linear System')
