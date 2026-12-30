
%% Tire Pressure Regulation System
% Tesla Model 3 RWD 2024

%% Physical constants
R_air = 287.05;          % Specific gas constant [J/(kg*K)]
p_atm = 101325;          % Atmospheric pressure [Pa]

%% Tire parameters
V_tire = 0.03452;        % Internal tire volume [m^3]
T_tire = 20 + 273.15;    % Internal temperature [K]
T_hot = 40 + 273.15;     % Increased temperature [K]
t_temp = 100;           % Temperature change time [s]

%% Pressure parameters
p_initial_FL = 2.4e5;    % Initial gauge pressure/Tire [Pa]
p_initial_FR = 2.6e5;
p_initial_RL = 2.9e5;
p_initial_RR = 3.2e5;       
p_ref = 2.9e5;           % Reference gauge pressure [Pa]
p_tolerance = 0.05e5;    % Pressure tolerance [Pa]

%% Temporary mass flow for testing
m_dot_test = 0.00025;    % Mass flow [kg/s]

%% Compressor - G1(s)
Q_comp = 28.5e-3/60;       % Free air flow [m^3/s]
rho_air = p_atm/(R_air*T_tire);

K_comp = rho_air*Q_comp; % Mass flow [kg/s]
tau_comp = 0.5;         % Time constant [s]

num_G1 = K_comp;
den_G1 = [tau_comp 1];

%% Solenoid valves - G2(s)
tau_valve_in = 0.013;     % Inlet time constant [s]
tau_valve_out = 0.013;    % Outlet time constant [s]

num_G2_in = 1;
den_G2_in = [tau_valve_in 1];

num_G2_out = 1;
den_G2_out = [tau_valve_out 1];

%% Tire transfer function G3(s)
K_tire = R_air*T_tire/V_tire;

num_G3 = K_tire;
den_G3 = [1 0];

m_initial_FL = (p_initial_FL + p_atm)*V_tire/(R_air*T_tire); %Ideal gas law
m_initial_FR = (p_initial_FR + p_atm)*V_tire/(R_air*T_tire);
m_initial_RL = (p_initial_RL + p_atm)*V_tire/(R_air*T_tire);
m_initial_RR = (p_initial_RR + p_atm)*V_tire/(R_air*T_tire);

%% Air flow parameters
critical_ratio = 0.528;

%% Outlet mass flow parameters
p_atm = 101325;          % Atmospheric pressure [Pa]
gamma_air = 1.4;         % Specific heat ratio
Cd = 0.64;                % Discharge coefficient
d_valve = 0.003;         % Valve orifice diameter [m]
A_max = pi*d_valve^2/4;  % Maximum opening area [m^2]

K_out = Cd*A_max*sqrt( ...
    gamma_air/(R_air*T_tire) * ...
    (2/(gamma_air+1))^ ...
    ((gamma_air+1)/(gamma_air-1)));

%% Pressure sensor - G4(s)
tau_pressure = 0.01;    % Time constant [s]

num_G4 = 1;
den_G4 = [tau_pressure 1];

%% Controller parameters

p_ref = 290000;      % Reference pressure [Pa]
delta_p = 5000;     % Hysteresis [Pa]
Ts = 0.05;          % Controller sample time [s]

%% Leakage parameters
m_dot_leak = 2e-5;   % Leakage mass flow [kg/s]

%% Temperature compensation parameters
T_ref = 20 + 273.15;    % Reference temperature [K]
K_temp_comp = (p_ref + p_atm)/T_ref;

%% Temperature sensor
tau_temperature = 5;   % Time constant [s]

A_temp = -1/tau_temperature;
B_temp = 1/tau_temperature;
C_temp = 1;
D_temp = 0;

%% Simulation parameters
t_sim = 100;             % Simulation time [s]
