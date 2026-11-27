// Constantes de temporización para el controlador unificado del cartucho
// Frecuencia del sistema: 40 MHz (período = 25 ns)

`ifndef CONSTANTES_TIEMPO_VH
`define CONSTANTES_TIEMPO_VH

// Reloj del sistema en MHz
`define CLK_FREQ_MHZ    40

// Tiempos físicos del bus del cartucho (en nanosegundos)
`define T_TURN_NS       50    // Tiempo de guarda al girar la dirección del bus de datos
`define T_SU_NS         150   // Setup: dirección y CS estables antes de RD_N o WR_N
`define T_ACC_NS        200   // Acceso: tiempo con RD_N en bajo antes de leer el dato
`define T_WP_NS         150   // Ancho del pulso WR_N en bajo durante escritura
`define T_HD_NS         100   // Hold: dato y CS sostenidos después de subir WR_N
`define T_PC_NS         150   // Pre-carga / reposo entre accesos consecutivos


`define NS_A_CICLOS(t_ns) (((t_ns) * `CLK_FREQ_MHZ + 999) / 1000)

`endif