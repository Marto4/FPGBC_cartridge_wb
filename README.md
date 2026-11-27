# FPGBC Cartridge Wishbone Controller
## Propósito del proyecto
El propósito de este repositorío se centra en diseñar un único controlador RTL que unifique el manejo de las memorias FRAM y FLASH/ROM del cartucho usando el estandar Whishbone y tomando como referencia los trabajos realizados por el grupo de la consola para la [FRAM](https://github.com/digital-un-2026-2/FPGBC_cartucho/tree/a2ad44e9fcd1bcc674f4aebbf3c0d4b30e50ffc0/fram_controller) y la [ROM](https://github.com/digital-un-2026-2/FPGBC_cartucho/tree/a2ad44e9fcd1bcc674f4aebbf3c0d4b30e50ffc0/cart_flash) así como lo trabajado en el siguiente [repositorío](https://github.com/JJmonsa/FPGBC_cartucho_litex.git).
## Carpetas revisadas
### Repositorio de la consola.
Inicialmente se reviso el repositorío de la consola, en donde se dieron los siguientes hallazgos:
- El controlador propuesto para la FRAM funciona perfectamente para la lectura y escritura de datos, sin embargo, falta adaptar este trabajo para que funcione bajo el protocolo Wishbone y no hayan problemas de integración con todo el sistema.
- El controlador propuesto para la ROM funciona en el caso específico de la calculadora, teniendo un problema ya que solo direcciona 14 bits, limitando la ROM a 16KB.

### Primera propuesta de integración.
Posteriormente, se reviso una primera propuesta como integración de estos controladores:
- Conecta los pines bidireccionales de entrada y salida del cartucho hacia Litex (Entrada, salida y habilitación), sin embargo existe conflicto con la asignación de algunos de los pines.
- Se unifican ambos controladores a traves del puente Wishbone, sin modificar el funcionamiento del controlador de la ROM, por lo que aún no se puede acceder a la capacidad completa de la misma.  

## Nueva propuesta

Se propone un único controlador con interfaz directa hacia el bus Wishbone y los pines físicos del cartucho, decidiendo si estos se conectan hacia la RAM o hacia la FLash. 
