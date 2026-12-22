%% Progetto di Sicurezza dei Sistemi di Controllo
% Studente: Alessandro Brescia
% Sistema : Circuito RC in Parallelo

%% Punto A: Simulazione Evoluzione Libera e Forzata
C = 200e-6; %Capacità
x0 = 5; %Condizione Iniziale
U0 = 0.1; %Ingresso gradino 100mA
t = 0:0.0001:0.15; %tempo di simulazione
%% Caso 1:  Resistenza = 20 Ohm
R1 = 20;
A1 = -1/(R1*C);
B1 = 1/C;
sys1 = ss(A1, B1, 1, 0);
% Simulazione e grafico caso 1
y_libera1 = initial(sys1, x0, t);
y_forzata1 = step(sys1*U0,t);

figure(1);
subplot(2,1,1);
plot(t,y_libera1, 'b', 'LineWidth',1.5); 
grid on; 
title('R=20 \Omega: Evoluzione Libera(Partenza da 5V)');
ylabel('Tensione [V]');

subplot(2,1,2);
plot(t, y_forzata1, 'r', 'LineWidth', 1.5);
grid on;
title ('R=20 \Omega: Risposta Forzata(Gradino 100mA)');
xlabel('Tempo[s]');
ylabel('Tensione [V]');

%% CASO 2: Resistenza = 100 Ohm
R2 = 100;
A2 = -1/(R2*C);
B2 = 1/C;
sys2 = ss(A2, B2, 1, 0);

% Simulazione e grafico caso 2
y_libera2 = initial(sys2, x0, t);      % Evoluzione libera
y_forzata2 = step(sys2 * U0, t);       % Risposta forzata

figure(2);
subplot(2,1,1);
plot(t, y_libera2, 'b', 'LineWidth', 1.5); 
grid on;
title('R = 100 \Omega: Evoluzione Libera (Partenza da 5V)');
ylabel('Tensione [V]');

subplot(2,1,2);
plot(t, y_forzata2, 'r', 'LineWidth', 1.5); 
grid on;
title('R = 100 \Omega: Risposta Forzata (Gradino 100mA)');
xlabel('Tempo [s]');
ylabel('Tensione [V]');



%% Parametri Punto (b)
R = 20;
C = 200e-6;
wc = 1/(R*C); % 250 rad/s

% Definiamo il sistema (Funzione di Trasferimento)
s = tf('s');
G = (1/C) / (s + 1/(R*C)); 

%% 1. Diagrammi di Bode
figure(3);
bode(G);
grid on;
title('Diagramma di Bode per R = 20 \Omega');

%% 2. Caso Frequenza Bassa: w1 = wc / 10
w1 = wc / 10; % 25 rad/s
T1 = (2*pi)/w1;
t1 = 0 : 0.001 : 3*T1;
u1 = sin(w1 * t1);
y1 = lsim(G, u1, t1);

figure(4);
subplot(3,1,1);
plot(t1, u1, 'k--', t1, y1/R, 'm', 'LineWidth', 1.5);
grid on;
title(['Bassa Frequenza: \omega = ', num2str(w1), ' rad/s(Normalizzato)']);
legend('Ingresso u(t)', 'Uscita y(t)');

%% 3. Caso Frequenza di Taglio: w2 = wc
w2 = wc; % 250 rad/s
T2 = (2*pi)/w2; 
t2 = 0 : 0.0001 : 3*T2;
u2 = sin(w2 * t2);
y2 = lsim(G, u2, t2);

subplot(3,1,2);
plot(t2, u2, 'k--', t2, y2/R, 'm', 'LineWidth', 1.5);
grid on;
title(['Frequenza di Taglio: \omega = ', num2str(w2), ' rad/s(Normalizzato)']);

%% 4. Caso Frequenza Alta: w3 = 10 * wc
w3 = 10 * wc; % 2500 rad/s
T3 = (2*pi)/w3; 
t3 = 0 : 0.00001 : 3*T3;
u3 = sin(w3 * t3);
y3 = lsim(G, u3, t3);

subplot(3,1,3);
plot(t3, u3, 'k--', t3, y3/R, 'm', 'LineWidth', 1.5);
grid on;
title(['Alta Frequenza: \omega = ', num2str(w3), ' rad/s(Normalizzato)']);
xlabel('Tempo [s]');