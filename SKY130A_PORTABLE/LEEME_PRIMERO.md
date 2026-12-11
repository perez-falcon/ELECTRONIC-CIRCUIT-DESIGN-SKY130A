# Proyecto académico SKY130A · Entrega final R2

La entrega reúne las 27 actividades oficiales del PDF, numeradas del 1 al 20 y del 27 al 33. Cada actividad ofrece acceso a sus esquemáticos, bancos, resultados pre-layout y post-layout, layouts Magic, GDSII e informes DRC y LVS. [PDF oficial](04_Documentacion/Actividades_diseno_electronico.pdf) · [Inventario](04_Documentacion/INVENTARIO.md) · [Guía de demostración](04_Documentacion/GUIA_DEMOSTRACION_27_ACTIVIDADES.md)

## Mejoras incorporadas

- **Etapa 27.** El visor abre 38 bancos interactivos de Xschem con 88 paneles integrados. La opción 2 solicita `REPRODUCIR` antes de abrir el banco. Usa **Simulate** para ejecutar Ngspice. Las ondas se actualizan al terminar con la versión de Xschem comprobada y también se pueden recargar con **Ctrl+clic** en **LOAD WAVES**. Cada corrida guarda resultados en su propia carpeta. [Guía de uso](04_Documentacion/GUIA_USO_PORTABLE.md)
- **Etapa 28.** Se integraron 177 copias corregidas de 41 símbolos de Xschem en los esquemáticos, bancos y subceldas. Se conservaron las interfaces y la conectividad. El cotejo de la Etapa 28 confirmó equivalencia eléctrica en 94 netlists de esquemas, bancos y dependencias frente a la Etapa 27.

## Instalación y comprobación

Extrae el ZIP en una carpeta nueva del sistema de archivos de Linux o WSL2. Desde `SKY130A_PORTABLE`, comprueba el manifiesto R2 y consulta el visor.

~~~bash
sha256sum --strict --quiet -c 05_Manifiestos/SHA256SUMS.txt
export PDK_ROOT=/usr/local/share/pdk
export PDK=sky130A
./circuitos --comprobar
./circuitos --inventario
./circuitos
~~~

La guía describe cómo configurar Python, las herramientas EDA, el PDK externo y la interfaz gráfica. El archivo `.zip.sha256` comprueba el ZIP descargado. `05_Manifiestos/SHA256SUMS.txt` comprueba el contenido extraído. Los manifiestos de cada revisión técnica documentan su contexto histórico. [Instalación](04_Documentacion/GUIA_INSTALACION_SKY130A.md) · [Informes y matrices](04_Documentacion/INFORMES_Y_MATRICES.md)

Las evidencias corresponden a las condiciones académicas ensayadas. Consulta el alcance pre-layout y post-layout, la temporización digital, las condiciones analógicas y el hallazgo abierto de RING5 antes de reutilizar los diseños. [Validación académica](04_Documentacion/INFORME_VALIDACION_FINAL.md) · [Limitaciones técnicas](04_Documentacion/LIMITACIONES_TECNICAS.md)
