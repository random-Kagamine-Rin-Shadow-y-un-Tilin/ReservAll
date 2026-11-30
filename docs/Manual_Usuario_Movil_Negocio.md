# Manual de usuario — ReservAll Negocio (app móvil)

**Aplicación:** ReservAll Negocio (`srln_negocio_app`)
**Versión de la app sobre la que se documenta:** 0.1.0 (build 1)
**Fecha del documento:** 27 de noviembre de 2026

---

## Tabla de contenido

1. Acerca de este manual
2. Qué es ReservAll Negocio
3. Primeros pasos: instalación, registro e ingreso
4. Cómo se organiza la app
5. Inicio: el panel de control
6. Negocios
7. Servicios y profesionales
8. Agenda
9. Reservas
10. Clientes
11. Reportes
12. Perfil y categorías
13. Notificaciones y avisos de reservas
14. Preguntas frecuentes y solución de problemas
15. Glosario rápido

---

## 1. Acerca de este manual

Este manual explica cómo usar la **app móvil del negocio** de ReservAll desde la pantalla del teléfono. Está escrito para el **dueño o administrador del negocio**, no para desarrolladores.

El contenido se obtuvo revisando directamente las pantallas de la aplicación, por lo que los textos entre comillas («Iniciar sesión», «Guardar cambios», etc.) son **exactamente los que aparecen en la pantalla**.

### Convenciones

| Notación | Significado |
|---|---|
| **«Texto entre comillas»** | Etiqueta, botón o mensaje literal de la app. |
| **Nota** | Información útil para evitar confusiones. |
| **Atención** | Situación que puede causar pérdida de datos o un error. |
| *Itálica* | Nombre de un concepto o estado del sistema. |

Los ejemplos de esta guía asumen que ya existe una cuenta de negocio activa.

---

## 2. Qué es ReservAll Negocio

ReservAll es una plataforma para gestionar citas y reservas de negocios de servicios (barberías, spas, salones de belleza, consultorios, restaurantes, etc.). La app móvil del negocio es la herramienta del dueño: con ella puede:

- Registrar y administrar **uno o varios negocios**.
- Publicar el **catálogo de servicios** y el **equipo de profesionales**.
- Configurar **horarios de atención**, **dirección** y **redes de contacto**.
- Revisar la **agenda** y gestionar las **reservas** (confirmar, rechazar, completar).
- Consultar el **listado de clientes** y los **reportes** del negocio.
- Recibir **avisos en el teléfono** de las próximas reservas.

La app necesita conexión a internet para consultar y guardar información. Los avisos de reservas se programan en el propio dispositivo, por lo que funcionan aunque la app esté cerrada, siempre que el sistema operativo lo permita.

---

## 3. Primeros pasos: instalación, registro e ingreso

### 3.1 Instalar la app

La app se distribuye como un archivo APK en las versiones publicadas del proyecto (GitHub **Releases**). En Android:

1. Descargue el APK correspondiente a la versión publicada.
2. Ábralo para instalarlo. Si el sistema solicita permiso, active **Instalar aplicaciones desconocidas** para el navegador o el administrador de archivos.
3. Al abrir la app por primera vez, permita las **notificaciones** cuando el sistema lo pregunte. Esto es necesario para recibir los avisos de reservas.

> **Nota:** si rechaza el permiso de notificaciones, podrá usar toda la app igualmente, pero no verá los avisos en la barra de estado del teléfono.

### 3.2 Crear una cuenta de negocio

En la pantalla de ingreso, toque **«Regístrate»** (junto a «¿No tienes cuenta?»). Se abre la pantalla **«Registro»** con el encabezado **«Crear cuenta de negocio»**.

Complete:

| Campo | Qué escribir | Validación |
|---|---|---|
| **«Nombre completo»** | Su nombre | Obligatorio, mínimo 2 caracteres. |
| **«Correo electrónico»** | Un correo válido | Obligatorio; si no tiene formato de correo, aparece «Ingresa un correo electrónico válido». |
| **«Contraseña»** | Mínimo 6 caracteres | «La contraseña debe tener al menos 6 caracteres». |
| **«Confirmar contraseña»** | Repita la contraseña | «Las contraseñas no coinciden» si son distintas. |

Los iconos de ojo (👁) permiten mostrar u ocultar la contraseña.

Toque **«Registrar negocio»**. Si todo es correcto verá el mensaje **«✅ Registro exitoso. Ahora inicia sesión.»** y volverá a la pantalla de ingreso.

> **Nota:** el registro crea una cuenta con perfil de **dueño de negocio** de forma automática; no hay que elegir un rol. La pantalla lo indica con el aviso «Te registrarás como dueño de negocio para poder gestionar tu establecimiento».

### 3.3 Iniciar sesión

En la pantalla **«Bienvenido»**:

1. Escriba su correo en **«Correo electrónico»** y su contraseña en **«Contraseña»**.
2. Toque **«Iniciar sesión»**.

Si los datos son incorrectos, aparece un aviso rojo en la parte superior con el motivo del error; puede cerrarlo con el botón **✕** e intentarlo de nuevo. Cuando el ingreso es correcto, la app abre directamente la pantalla **«Mi Negocio»**.

Si ha olvidado su contraseña, toque **«¿Olvidaste tu contraseña?»** (vea el apartado 3.4).

### 3.4 Recuperar la contraseña

1. En la pantalla de ingreso, toque **«¿Olvidaste tu contraseña?»**.
2. En **«Recuperar contraseña»**, escriba su correo y toque **«Enviar código»**.
3. La pantalla cambia a **«Revisa tu correo»**. El sistema indica cuánto tiempo es válido el código: «El código es válido durante *N* minutos.», donde *N* lo define el servidor.
4. Abra su correo y copie el **código de 6 dígitos**.
5. Toque **«Ya tengo el código»**. En la pantalla **«Nueva contraseña»**, complete:

   | Campo | Validación |
   |---|---|
   | **«Correo electrónico»** | Ya viene precargado; debe coincidir con el usado en el paso 2. |
   | **«Código de verificación»** | 6 dígitos exactos. |
   | **«Nueva contraseña»** | Mínimo 8 caracteres, con mayúscula, minúscula y número. |
   | **«Confirmar contraseña»** | Debe ser igual a la nueva. |

6. Toque **«Actualizar contraseña»**. Aparece el diálogo **«Contraseña actualizada»** con el mensaje «Inicia sesión de nuevo con tu nueva contraseña.». Toque **«Aceptar»** e ingrese con la contraseña nueva.

> **Nota:** en entornos de desarrollo, la pantalla puede mostrar el código directamente con el texto «Modo desarrollo: tu código es ...». En producción ese texto no aparece; el código siempre llega por correo.

### 3.5 Cerrar sesión

Hay dos formas:

- En la pantalla **«Mi Negocio»** (pestaña Inicio), toque el icono de salida en la esquina superior derecha.
- En la pestaña **«Perfil»**, toque el botón rojo **«Cerrar sesión»**.

La sesión se cierra y vuelve a la pantalla de ingreso.

> **Atención:** la sesión se guarda solo mientras la app está abierta. Si expira, vuelva a iniciar sesión; no se pierde la información del negocio, que sigue en el servidor.

---

## 4. Cómo se organiza la app

Al ingresar aparece una barra inferior con cuatro pestañas:

| Pestaña | Para qué sirve |
|---|---|
| **«Inicio»** | Panel general: sus negocios, accesos rápidos y próximas reservas. |
| **«Negocios»** | Lista completa de sus negocios, con filtros y alta de nuevos negocios. |
| **«Reservas»** | Gestión de reservas del negocio que elija. |
| **«Perfil»** | Datos de su cuenta, edición del perfil y cerrar sesión. |

### Elegir un negocio

Muchas funciones (Servicios, Agenda, Clientes, Reportes, Personal y Reservas) se trabajan **por negocio**. Al abrirlas desde Inicio:

- Si **no tiene negocios registrados**, aparece el diálogo **«Sin negocios registrados»** con el mensaje «Para abrir *módulo* primero registra un negocio.». Puede tocar **«Registrar negocio»** o **«Cancelar»**.
- Si tiene **un solo negocio**, la pantalla se abre directamente.
- Si tiene **varios negocios**, aparece una hoja inferior con el título «Elige un negocio para abrir *módulo*». Toque el negocio deseado; cada fila muestra el nombre y la descripción.

En la pestaña **«Reservas»** el funcionamiento es similar: con un solo negocio se abre la lista directamente; con varios aparece el texto **«Elige un negocio»** y la lista de negocios.

### Actualizar los datos

- En la pestaña **«Negocios»**, toque el icono de actualizar (↻) en la barra superior, o deslice el dedo hacia abajo sobre la lista.
- En **«Inicio»**, deslice hacia abajo para recargar negocios y próximas reservas.

---

## 5. Inicio: el panel de control

La pestaña **«Inicio»** tiene la barra superior **«Mi Negocio»** y cuatro bloques:

### 5.1 Tarjeta del usuario

Muestra su inicial, nombre, correo y la etiqueta verde **«Dueño de negocio»**.

### 5.2 Mis Negocios

Muestra hasta **dos** negocios como tarjetas. Toque una tarjeta para abrir su **«Detalle del Negocio»**. El enlace **«Ver todos»** (o «Ver *N* negocios más») lleva a la pestaña Negocios.

### 5.3 Acceso rápido

Son ocho botones en cuadrícula de dos columnas:

| Acceso | Abre |
|---|---|
| **«Mis Negocios»** | Pestaña Negocios. |
| **«Reservas»** | Pestaña Reservas. |
| **«Servicios»** | Catálogo de servicios del negocio elegido. |
| **«Agenda»** | Agenda del negocio elegido. |
| **«Clientes»** | Clientes del negocio elegido. |
| **«Reportes»** | Reportes del negocio elegido. |
| **«Personal»** | Profesionales del negocio elegido. |
| **«Registrar Negocio»** | Formulario de alta de negocio. |

Los módulos Servicios, Agenda, Clientes, Reportes y Personal piden antes la selección de negocio descrita en el apartado 4.

### 5.4 Próximas reservas

Bajo el título **«Próximas reservas»** aparecen hasta **cuatro** reservas de los próximos 7 días en estado *pendiente* o *confirmada*, ordenadas por fecha y hora. Cada fila muestra:

- A la izquierda, día/mes y hora de inicio.
- El nombre del cliente.
- El servicio (y el negocio, si tiene más de uno).
- A la derecha, una etiqueta de color con el estado.

Toque una fila para abrir el detalle de la reserva. El enlace **«Ver todas»** abre la pestaña Reservas. Si no hay reservas, aparece el mensaje «No hay reservas próximas. Cuando tus clientes reserven aparecerán aquí.» y un botón **«Abrir reservas»**. Si falla la consulta, aparece un botón **«Reintentar»**.

---

## 6. Negocios

### 6.1 Registrar un negocio

Se abre desde el botón **«+»** de la pestaña Negocios, desde el acceso rápido **«Registrar Negocio»** o desde el estado vacío de Inicio. La pantalla se llama **«Registrar Negocio»**.

1. **Imagen (opcional):** toque el área que dice **«Toca para seleccionar imagen»**. Se abre la galería; la imagen se ajusta a 1024 píxeles y calidad 80.
2. **«Nombre del negocio»:** obligatorio, mínimo 3 caracteres («El nombre debe tener al menos 3 caracteres»).
3. **«Descripción»:** obligatoria, mínimo 10 caracteres («La descripción debe tener al menos 10 caracteres»).
4. **«Categoría»:** despliegue las opciones y elija una; si no elige ninguna, aparece «Selecciona una categoría» y el aviso naranja «Por favor selecciona una categoría».
5. Toque **«Registrar Negocio»**.

Si todo sale bien: mensaje verde **«✅ Negocio registrado exitosamente»** y se abre la pantalla **«Mis Negocios»**.

> **Atención:** si la imagen no se puede subir, el negocio queda registrado de todos modos y puede aparecer el mensaje «Negocio registrado, pero falló la imagen: ...» al volver a la lista. Puede corregir la imagen más adelante desde **«Editar negocio»**.

### 6.2 Lista de negocios y filtros

La pantalla **«Mis Negocios»** (pestaña Negocios o pantalla independiente) muestra tres chips de filtro:

- **«Todos (N)»**
- **«Activos (N)»**
- **«Inactivos (N)»**

Cada tarjeta muestra la imagen, nombre, descripción, categoría y una etiqueta **«Activo»** o **«Inactivo»**. Un punto verde con ✓ o rojo con ✕ sobre la imagen indica el estado. Toque la tarjeta para abrir el detalle.

El botón flotante **«Nuevo Negocio»** abre el alta. Si no hay negocios, aparece el mensaje «No tienes negocios registrados / Registra tu primer negocio» y el botón **«Registrar Negocio»**.

> **Nota:** la pestaña «Negocios» del inicio muestra la misma lista pero sin los chips de filtro.

### 6.3 Detalle del negocio

La pantalla **«Detalle del Negocio»** muestra, de arriba abajo:

1. Imagen del negocio (o un icono si no tiene imagen).
2. Nombre y etiqueta «Categoría: ...».
3. Bloque **«Descripción»** con el texto registrado.
4. Tarjeta **«Dirección»**: muestra el resumen (calle, número, ciudad, estado, código postal y país) o «Sin dirección registrada». El botón **«Registrar»** o **«Editar»** abre el formulario de dirección.
5. Bloque **«Gestión del Negocio»** con seis tarjetas: **Profesionales**, **Servicios**, **Agenda**, **Clientes**, **Reportes** y **Reservas**.
6. Sección **«Redes de contacto»**, con un botón **➕** («Agregar») para añadir redes y botones de editar/borrar en cada red. Si no hay, muestra «Sin redes de contacto registradas».
7. Sección **«Horarios de atención»**, con un botón **➕** («Agregar») para añadir turnos y botones de editar/borrar. Si no hay, muestra «Sin horarios registrados».
8. Tarjeta de estado con un interruptor.

En la barra superior, el icono de lápiz (**«Editar negocio»**) abre **«Editar Negocio»**.

#### Activar o desactivar el negocio

El interruptor de la tarjeta de estado cambia la visibilidad pública:

- **«Negocio activo»** — «Los clientes pueden ver y reservar».
- **«Negocio inactivo»** — «Los clientes no pueden ver el negocio».

Al cambiarlo aparece el mensaje **«✅ Negocio activado»** o **«⚠️ Negocio desactivado»**.

#### Eliminar un negocio

El botón **«Eliminar negocio»** abre el diálogo **«¿Eliminar negocio?»** con el texto «El negocio será desactivado y los clientes no podrán verlo.». Botones: **«Cancelar»** y **«Confirmar»** (en rojo). Al confirmar se muestra **«✅ Negocio eliminado»** y se vuelve a la lista.

> **Nota:** "eliminar" no borra el negocio permanentemente: lo **desactiva**, por lo que deja de ser visible para los clientes.

### 6.4 Editar el negocio

La pantalla **«Editar Negocio»** precarga nombre, descripción y categoría. Permite:

- Tocar **«Toca para cambiar la imagen»** para elegir otra foto de la galería.
- Modificar **«Nombre del negocio»**, **«Descripción»** y **«Categoría»**.
- Toque **«Guardar cambios»**.

 mensaje de éxito: **«✅ Negocio actualizado»**.

### 6.5 Dirección

Desde la tarjeta **«Dirección»** del detalle se abre **«Registrar dirección»** o **«Editar dirección»**.

1. Use el campo **«Buscar dirección»** (pista: «Calle, ciudad, estado o código postal») y toque el icono de búsqueda o la lupa. Con menos de 3 caracteres aparece «Escribe al menos 3 caracteres».
2. Toque uno de los resultados para rellenar automáticamente todos los campos.
3. Revise o complete manualmente: **«Calle»**, **«Número exterior»**, **«Número interior»** (opcional), **«Ciudad»**, **«Estado»**, **«Código postal»**, **«País»** (por defecto «México»), **«Latitud»** y **«Longitud»**.

El texto de ayuda indica: «Busca una dirección para rellenar las coordenadas automáticamente.»

4. Toque **«Registrar dirección»** o **«Guardar cambios»**.

> **Atención:** latitud y longitud deben ser números; si no lo son aparece «Latitud y longitud deben ser números».

### 6.6 Redes de contacto

En **«Agregar Contacto»**:

1. Elija **«Tipo de red»**: Facebook, Instagram, WhatsApp, Teléfono, TikTok, X (Twitter) o Sitio Web.
2. Escriba el enlace en el campo dinámico: **«URL o enlace»**, o **«Número de teléfono»** si eligió Teléfono.
   - Las URL deben comenzar con `http://` o `https://`.
   - El teléfono debe tener al menos 10 dígitos.
3. Toque **«Agregar contacto»**. Mensaje: **«✅ Contacto agregado»**.

La pantalla avisa: «Solo puedes tener una red de cada tipo. Si ya tienes Facebook, elige otra red.»

Para modificar una red, toque el lápiz: se abre **«Editar *nombre de la red*»**, donde se cambia la **«URL o enlace»** y se toca **«Guardar cambios»** (**«✅ Contacto actualizado»**). El botón de basura abre el diálogo **«¿Eliminar contacto?»**, con el texto «Se eliminará "*red*"»; al confirmar aparece **«✅ Contacto eliminado»**.

> **Nota:** al editar un contacto de tipo Teléfono, el campo sigue pidiendo una URL `http(s)`. Es una limitación de la versión actual: si necesita cambiar el número, elimine el contacto y vuelva a agregarlo como Teléfono.

### 6.7 Horarios de atención

En **«Nuevo horario»**:

| Control | Valor por defecto |
|---|---|
| **«Día»** | Lunes (Lunes a Domingo) |
| **«Hora de apertura»** | 09:00 |
| **«Hora de cierre»** | 18:00 |
| **«Descanso (opcional)»** | Sin descanso |
| **«Duración del descanso (minutos)»** | 60 |
| **«Turno activo»** | Activado |

Toque cada tarjeta de hora para abrir el selector de hora del teléfono. Si desea descanso, toque **➕** en la tarjeta de descanso, elija la hora y la duración. El interruptor **«Turno activo»** explica: «Los turnos inactivos no se consideran para reservas».

Toque **«Guardar horario»**. Reglas:

- La apertura debe ser menor que el cierre: «La hora de apertura debe ser menor que la de cierre».
- La duración del descanso debe estar entre 0 y 240 minutos.
- El descanso debe estar dentro del horario de atención.

En **«Editar *día*»** se pueden cambiar las mismas horas, el descanso y el interruptor **«Turno activo»**, y se guarda con **«Guardar cambios»** (**«✅ Horario actualizado»**). Borrar un horario abre el diálogo **«¿Eliminar horario?»** / «Se eliminará el horario del *día*.» y, al confirmar, muestra **«✅ Horario eliminado»**.

---

## 7. Servicios y profesionales

### 7.1 Catálogo de servicios

La pantalla **«Catálogo de Servicios»** muestra cada servicio con:

- Nombre (si está inactivo, aparece tachado y en gris).
- Precio y duración, por ejemplo «$120.0 - 60 min».
- Si tiene profesionales asignados: «Con: *nombre1, nombre2*».
- Etiqueta **«Activo»** o **«Inactivo»**.

Acciones por servicio:

- Interruptor para activar/desactivar. Si falla: «Error al cambiar estado».
- Lápiz para **«Editar Servicio»**.
- Basura para eliminar: diálogo **«¿Eliminar?»** / «Se eliminará *nombre del servicio*», con **«Cancelar»** y **«Eliminar»**.

El botón **➕** abre **«Nuevo Servicio»**. Si no hay servicios: «No hay servicios registrados».

### 7.2 Nuevo servicio

| Campo | Valor inicial | Observación |
|---|---|---|
| **«Nombre del servicio»** | Vacío | Obligatorio («Requerido»). |
| **«Descripción (opcional)»** | Vacía | Hasta 3 líneas. |
| **«Precio»** | `0` | Teclado numérico. |
| **«Duración (min)»** | `60` | Teclado numérico. |
| **«Categoría»** | «Servicio» | Opciones: Servicio, Mesa, Producto. |
| **«Cantidad»** | `1` | Teclado numérico. |
| **«Profesionales asignados»** | Ninguno | Casillas con nombre y especialidad. |

Si aún no hay profesionales, aparece en rojo: «No hay profesionales. Registra uno primero.».

Toque **«Guardar Servicio»**. Éxito: **«✅ Servicio agregado»**.

> **Atención:** si escribe texto en Precio, Duración o Cantidad, la app usa silenciosamente 0, 60 y 1 respectivamente. Revise estos valores antes de guardar.

### 7.3 Editar servicio

La pantalla **«Editar Servicio»** precarga todos los datos y añade el interruptor **«Servicio Activo»**, con la explicación «Si está inactivo, no se mostrará a los clientes». El botón se llama **«Guardar Cambios»** y el mensaje de éxito es **«✅ Servicio actualizado»**.

### 7.4 Profesionales

La pantalla **«Profesionales»** muestra una lista con la inicial del nombre, el nombre y la especialidad (o «Sin especialidad»). El botón **➕** abre **«Nuevo Profesional»**:

- **«Nombre»**: obligatorio («Requerido»), pista «Ej: Dra. Ana».
- **«Especialidad (opcional)»**: pista «Ej: Psicóloga Clínica».
- Botón **«Guardar»**. Éxito: **«✅ Profesional agregado»**.

Para editar, toque el lápiz (**«Editar»**): se abre la misma pantalla en modo **«Editar Profesional»**, con los datos precargados y el interruptor **«Activo»**, cuyo texto advierte: «Los profesionales inactivos no reciben nuevas reservas.». Guarde con **«Guardar cambios»** (**«✅ Profesional actualizado»**).

Para borrar, toque la basura: diálogo **«¿Eliminar?»** / «Se eliminará a *nombre*», botones **«Cancelar»** y **«Eliminar»**.

> **Nota:** un profesional recién creado queda activo automáticamente.

---

## 8. Agenda

La pantalla **«Agenda»** muestra la disponibilidad del negocio en bloques de **7 días**. Se abre desde el acceso rápido «Agenda» de Inicio o desde la tarjeta «Agenda» del detalle del negocio.

### 8.1 Barra superior y rango de fechas

La barra superior dice **«Agenda»** y tiene:

- Icono de actualizar (**«Actualizar»**).
- Botón flotante **«Bloquear»** para crear un bloqueo.

Debajo aparece una tarjeta con:

- **«◀»** («Rango anterior»): retrocede 7 días.
- El rango actual en formato `dd/MM/yyyy — dd/MM/yyyy`.
- **«Ir a hoy»**: vuelve al rango que empieza hoy.
- **«▶»** («Rango siguiente»): avanza 7 días.

> **Nota:** la agenda no tiene selector de día/semana; los rangos se recorren de 7 en 7 días y tampoco hay un calendario para elegir un rango arbitrario.

También puede deslizar hacia abajo sobre la lista para actualizar.

### 8.2 Resumen del rango

La tarjeta **«Resumen del rango»** muestra ocho contadores: **Reservas**, **Pendientes**, **Confirmadas**, **Completadas**, **Canceladas**, **Días abiertos**, **Bloqueados** y **Cerrados**.

### 8.3 Tarjetas por día

Cada día muestra:

- Encabezado «*día de la semana* · `dd/MM/yyyy`» y una etiqueta: **«Bloqueado»** (rojo), **«Abierto»** (verde) o **«Cerrado»** (gris).
- Los horarios del día en formato `HH:mm - HH:mm`, con el detalle «· descanso HH:mm (N min)» si aplica y «· inactivo» si el turno está desactivado.
- Chips con el número de **reservas**, **espacios libres** y, si hay, **bloqueos**.
- Una lista de reservas con el formato **`HH:mm · cliente · servicio`** y el estado a la derecha.
- Los bloqueos existentes, con el icono 🚫 y el texto «Día completo» o el rango `HH:mm - HH:mm`, seguido del motivo si se indicó. Cada bloqueo tiene un botón de basura para eliminarlo.

> **Nota:** las reservas dentro de la agenda **no son táctiles**. Para ver el detalle de una reserva, abra la pestaña «Reservas».

### 8.4 Crear un bloqueo

Toque el botón flotante **«Bloquear»**. En el diálogo **«Nuevo bloqueo»**:

1. Toque la fila **«Fecha»** y elija el día (permitido desde 30 días atrás hasta 365 días adelante).
2. Deje activado **«Bloquear todo el día»** si quiere cerrar el día completo.
3. Si solo quiere bloquear un rango, desactive el interruptor y toque **«Inicio»** y **«Fin»** para elegir las horas (por defecto 13:00 y 14:00).
4. Escriba un **«Motivo (opcional)»** (máximo 255 caracteres).
5. Toque **«Bloquear»**.

Mensajes: **«✅ Bloqueo creado»** o «No se pudo crear el bloqueo».

Validaciones: «Indica la hora de inicio y de fin.» y «La hora de inicio debe ser menor que la de fin.»

### 8.5 Eliminar un bloqueo

Toque el icono de basura junto al bloqueo. El diálogo **«Eliminar bloqueo»** indica:

- Día completo: «Se liberará el día `dd/MM/yyyy` completo.»
- Rango: «Se liberará el rango `HH:mm - HH:mm` del `dd/MM/yyyy`.»

Botones: **«Cancelar»** y **«Eliminar»**. Éxito: **«✅ Bloqueo eliminado»**.

Si no hay datos: «No hay información de agenda» o «No hay días en este rango». Si falla la carga, aparece **«Reintentar»**.

---

## 9. Reservas

La pestaña **«Reservas»** o la tarjeta **«Reservas»** del detalle del negocio abren la gestión de reservas. Si tiene varios negocios, primero elija uno (apartado 4).

### 9.1 Buscar y filtrar

La pantalla **«Reservas»** tiene:

- Un campo de búsqueda con la pista **«Buscar por cliente o correo»**. La búsqueda se aplica al pulsar **Enter**; el botón **«✕»** («Limpiar búsqueda») la borra.
- Dos chips: **«Próximas»** y **«Historial»**. El modo *Historial* muestra las reservas pasadas.
- Un chip **«Limpiar filtros»**, visible solo cuando hay filtros activos.
- El icono de filtro en la barra superior abre la hoja **«Filtrar reservas»**:

  | Filtro | Cómo se usa |
  |---|---|
  | **«Estado»** | Elija una etiqueta: «Pendiente», «Confirmada», «Cancelada» o «Completada». Toque la misma etiqueta para quitarla. |
  | **«Fecha»** | Toque **«Elegir fecha»** y seleccione un día (de hoy − 365 a hoy + 365). El botón ✕ lo elimina. |
  | **«Personal»** | Despliegue la lista y elija un profesional o **«Todos»**. |

  Botones: **«Limpiar»** (quita estado, fecha y profesional) y **«Aplicar»**.

Debajo de la búsqueda aparecen chips con cada filtro activo (el texto buscado entre comillas, el estado, la fecha y el profesional); toque la **✕** de un chip para quitar solo ese filtro.

> **Nota:** el botón **«Limpiar»** de la hoja de filtros **no borra la búsqueda por texto**. Para quitarla, use «Limpiar búsqueda» o «Limpiar filtros». El modo «Historial» tampoco cuenta como filtro activo.

La lista se carga de 20 en 20: al llegar al final se cargan más automáticamente. Si no hay resultados: **«No hay reservas para estos filtros»**. Si falla la carga: botón **«Reintentar»**.

### 9.2 Cómo se ve una reserva

Cada tarjeta muestra:

- Fecha y hora: `dd/MM/yyyy · HH:mm`.
- Una etiqueta de estado:

  | Estado | Color |
  |---|---|
  | **«Pendiente»** | Amarillo |
  | **«Confirmada»** | Verde |
  | **«Cancelada»** | Rojo |
  | **«Completada»** | Verde azulado |

- Nombre del servicio.
- «Cliente: *nombre*».
- «Profesional: *nombre*» o «Profesional: Sin asignar» (en amarillo y cursiva cuando no hay profesional).

### 9.3 Confirmar o rechazar desde la lista

Las tarjetas en estado **«Pendiente»** muestran dos botones:

- **«Rechazar»** (rojo): abre el diálogo **«Rechazar reserva»**. Escriba el **«Motivo del rechazo»** (pista: «Explica brevemente al cliente...», mínimo 3 caracteres, máximo 500) y toque **«Rechazar»**. Mensaje: «Reserva #*id* rechazada».
- **«Confirmar»** (color principal): mensaje «✅ Reserva #*id* confirmada».

Mientras se procesa la acción, los botones se deshabilitan y aparece un indicador de carga. Si falla, el estado anterior se restaura y aparece el motivo del error.

> **Atención:** el motivo del rechazo se guarda y se muestra en el detalle de la reserva. Escriba una explicación clara para el cliente.

Desde la lista **no** se pueden completar reservas ni asignar profesional; hágalo desde el detalle.

### 9.4 Detalle de la reserva

Toque una tarjeta para abrir **«Detalle de reserva»**. La pantalla muestra:

- Número de reserva (**#*id***) y etiqueta de estado.
- **«Fecha»** (`dd/MM/yyyy`) y **«Hora»** (`HH:mm` o `HH:mm - HH:mm`).
- Sección **«Cliente»**: «Nombre» y «Correo».
- Sección **«Servicio»**: «Nombre», «Duración» (*n* min), «Precio» (`$n.nn`) y «Categoría» si existe.
- Sección **«Personal asignado»**: «Profesional» (o «Sin asignar (mesa)») y «Especialidad».
- Sección **«Negocio»**: «Nombre».
- **«Comentario del cliente»**, si lo hay.
- **«Motivo del rechazo»**, en rojo, si la reserva fue rechazada.

#### Acciones según el estado

| Estado | Botón izquierdo | Botón derecho |
|---|---|---|
| **Pendiente** | **«Rechazar»** | **«Confirmar»** |
| **Confirmada** | **«Cancelar»** | **«Completar»** |
| **Cancelada** o **Completada** | Sin botones de acción | — |

**«Cancelar»** abre el diálogo **«Cancelar reserva»** con el texto «La reserva quedará marcada como cancelada.» y los botones **«Volver»** y **«Cancelar reserva»** (rojo).

Mensajes de confirmación: «✅ Reserva confirmada», «Reserva rechazada», «✅ Reserva completada» y «Reserva cancelada». Si algo falla, aparece «Error» o el motivo que envía el servidor.

#### Asignar profesional

En reservas **pendientes** o **confirmadas**, la sección «Personal asignado» tiene un botón **«Asignar»** (o **«Cambiar»**). Se abre una lista con la opción **«Sin asignar (mesa)»** y los profesionales del negocio. Toque el deseado; aparece **«Personal actualizado»**.

---

## 10. Clientes

La pantalla **«Clientes»** muestra las personas que han reservado en el negocio. Incluye el icono de actualizar (**«Actualizar»**) en la barra superior y un campo con la pista **«Buscar por nombre o correo»**. La búsqueda se aplica al pulsar Enter o al tocar **«✕»** para limpiarla. Debajo se indica el total: «*N* cliente» o «*N* clientes».

Cada tarjeta muestra:

- Inicial del nombre, nombre y correo.
- Chips: «*N* reservas», «*N* completadas», «*N* activas» (si hay) y «*N* canceladas» (si hay).
- «Gastado: $*monto*» y, si aplica, «Favorito: *servicio*».

Si no hay clientes con reservas, aparece **«Aún no hay clientes con reservas»**.

### 10.1 Detalle del cliente

Toque una tarjeta para abrir la pantalla con el nombre del cliente como título. Muestra:

- Una tarjeta resumen con el avatar, nombre, correo y cinco contadores: **Reservas**, **Completadas**, **Activas**, **Canceladas** y **Total gastado**.
- Si hay servicio favorito: «Servicio favorito: *nombre*».
- El bloque **«Historial de reservas»**, con una tarjeta por reserva. Toque una para ver su detalle.

Si el cliente no tiene reservas: «Este cliente no tiene reservas registradas». Desde esta pantalla **no** se pueden confirmar ni rechazar reservas: solo consultar.

---

## 11. Reportes

La pantalla **«Reportes»** muestra el rendimiento del negocio en un rango de fechas. Por defecto muestra los **últimos 30 días**.

### 11.1 Cambiar el rango

El banner con el rango `dd/MM/yyyy — dd/MM/yyyy` y el número de días es táctil. También puede usar el icono de calendario (**«Cambiar rango»**) en la barra superior. Se abre un selector de rango; puede elegir fechas desde 730 días atrás hasta hoy. El icono de actualizar (**«Actualizar»**) recarga los datos.

### 11.2 Totales

La tarjeta **«Totales»** muestra nueve métricas:

| Métrica | Formato |
|---|---|
| **Ingresos** | `$` con 2 decimales |
| **Reservas** | Entero |
| **Completadas** | Entero |
| **Canceladas** | Entero |
| **Pendientes** | Entero |
| **Confirmadas** | Entero |
| **Ticket promedio** | `$` con 2 decimales |
| **Tasa cancelación** | Porcentaje con 1 decimal |
| **Clientes únicos** | Entero |

### 11.3 Comparación con el periodo anterior

La tarjeta **«Comparación con el periodo anterior»** muestra la variación de **Reservas** e **Ingresos** respecto al periodo anterior calculado por el servidor:

- Flecha hacia arriba verde y un valor positivo si aumentó.
- Flecha hacia abajo roja y un valor negativo si disminuyó.

> **Nota:** el periodo anterior lo determina el servidor; no se puede cambiar desde la app.

### 11.4 Desgloses

El resto de la pantalla son listas de texto dentro de tarjetas (la app **no muestra gráficos**):

| Sección | Qué muestra |
|---|---|
| **«Servicios top»** | Servicio, número de reservas y completadas, e ingresos. Vacío: «Sin servicios en el rango». |
| **«Personal top»** | Profesional, reservas y completadas, e ingresos. Vacío: «Sin personal en el rango». |
| **«Reservas por estado»** | Total de Pendiente, Confirmada, Cancelada y Completada. Vacío: «Sin reservas en el rango». |
| **«Días de la semana»** | Reservas e ingresos por día de la semana. |
| **«Horas pico»** | Horas con más reservas (formato `HH:00`). |
| **«Evolución diaria»** | Por día: reservas, canceladas e ingresos (`dd/MM`). |

Cuando no hay datos aparece «Sin datos» o «Sin datos en el rango». Si falla la consulta: botón **«Reintentar»**.

---

## 12. Perfil y categorías

La pestaña **«Perfil»** muestra su avatar (la primera letra del nombre), su nombre, la etiqueta «Dueño de negocio», tres tarjetas de estadísticas (**Negocios**, **Reservas**, **Servicios**) y un bloque de datos: **«Nombre»**, **«Correo»**, **«Rol»** (Dueño de negocio) y **«Fecha de registro»** (actualmente «Sin información»).

> **Nota:** las tarjetas de estadísticas muestran el valor `0` de forma fija en esta versión; no reflejan el total real.

### 12.1 Editar perfil

Toque **«Editar perfil»**. La pantalla **«Editar perfil»** precarga nombre y correo.

| Campo | Observación |
|---|---|
| **«Nombre»** | Obligatorio, mínimo 2 caracteres. |
| **«Correo electrónico»** | Debe tener formato válido. |
| **«Contraseña actual»** | Solo si cambia el correo o la contraseña. |
| **«Nueva contraseña (opcional)»** | Mínimo 8 caracteres, mayúscula, minúscula y número. |
| **«Confirmar nueva contraseña»** | Debe coincidir. |

Bajo el título **«Cambios sensibles»** se explica: «Necesitas tu contraseña actual para cambiar el correo o establecer una nueva contraseña.»

Toque **«Guardar cambios»**. Posibles mensajes:

- «No hay cambios para guardar».
- «Ingresa tu contraseña actual para cambiar el correo o la contraseña».
- «Perfil actualizado correctamente» (y vuelve al Perfil).

### 12.2 Administrar categorías (solo administradores)

Si su cuenta tiene rol `admin`, aparece el botón **«Administrar categorías»**. No está disponible para cuentas de dueño de negocio.

La pantalla **«Administrar categorías»** permite:

- Ver cada categoría con ✔ verde (activa) o ✖ rojo (inactiva), el número de «negocio(s)» asociados y su descripción.
- **«+»** para crear: diálogo **«Nueva categoría»** con **«Nombre»** (entre 2 y 100 caracteres), **«Descripción (opcional)»** (máximo 500) e interruptor **«Categoría activa»**. Botón **«Guardar»**; mensaje «Categoría creada» o «Categoría actualizada».
- Lápiz para editar (**«Editar categoría»**).
- Basura para borrar: diálogo **«Eliminar categoría»** con el aviso «Si tiene negocios asociados, el backend no permitirá borrarla.»

La lista incluye también las categorías inactivas.

---

## 13. Notificaciones y avisos de reservas

La app programa un **aviso local** en el teléfono para cada reserva próxima (pendiente o confirmada) que carga en el resumen de Inicio.

- El aviso se muestra a la hora de inicio de la reserva, aunque la app esté cerrada.
- El título del aviso es **«Tu reserva empieza ahora»** y el texto sigue el formato «*cliente* · *servicio* · *HH:mm* · *negocio*».
- No se usa Firebase ni mensajería remota: los avisos se programan en el propio dispositivo.
- Para que existan, la app debe haber consultado la agenda al menos una vez y la hora del teléfono debe ser correcta.
- Android 12 o superior puede denegar las alarmas exactas; en ese caso se usa una alarma aproximada.
- Al cerrar sesión, los avisos programados se cancelan.

> **Notas:**
>
> - Si no ve avisos, compruebe que concedió el permiso de notificaciones y que el teléfono tiene la fecha y hora automáticas activadas.
> - Los avisos solo se reprograman al abrir o actualizar la pestaña **Inicio**. Si entra directamente en «Reservas», no se reprograman.
> - Al tocar el aviso **no se abre automáticamente** la pantalla de reservas: abra la app y use la pestaña «Reservas».

---

## 14. Preguntas frecuentes y solución de problemas

| Situación | Qué hacer |
|---|---|
| **«No se puede conectar al servidor»** | Compruebe su conexión a internet. Si está desarrollando contra un servidor local, asegúrese de que esté corriendo y de haber configurado la redirección del puerto (`adb reverse`). |
| **No aparece el negocio en la app del cliente** | Revise que el negocio esté **activo** en «Detalle del Negocio» y que tenga dirección, horarios y servicios publicados. Un negocio inactivo no es visible para los clientes. |
| **Un servicio no aparece a los clientes** | Compruebe que el interruptor del servicio esté en **«Activo»**; en la lista, los inactivos aparecen tachados. |
| **Un profesional no recibe reservas nuevas** | Edite el profesional y active el interruptor **«Activo»**. |
| **Un horario no se aplica** | Revise que el turno esté activo y que la hora de apertura sea menor que la de cierre. |
| **La sesión se cerró sola** | Vuelva a iniciar sesión. Las cookies se guardan solo en memoria mientras la app está abierta. |
| **No llegan avisos de reservas** | Confirme el permiso de notificaciones, que la app haya abierto la agenda al menos una vez y que el reloj del teléfono sea correcto. |
| **Un botón no responde / aparece un aviso rojo** | Lea el mensaje en el aviso: indica el motivo del error. Corrija el dato y vuelva a intentarlo. |
| **El formulario no termina de verse con el teclado abierto** | Oculte el teclado con el botón de retroceso del teléfono. Ocurre especialmente en «Nuevo Profesional» en pantallas pequeñas. |

---

## 15. Glosario rápido

| Término | Significado |
|---|---|
| **Negocio activo / inactivo** | Un negocio inactivo no se muestra a los clientes. «Eliminar negocio» lo desactiva. |
| **Servicio activo / inactivo** | Un servicio inactivo no se muestra a los clientes; en la lista aparece tachado. |
| **Turno activo** | Horario que se considera al calcular reservas. |
| **Profesional** | Miembro del equipo que puede atender reservas; si está inactivo no recibe nuevas. |
| **Categoría** | Clasificación pública del negocio (Barbería, Spa, Restaurante, Belleza, etc.). |
| **`snrl_access_token` / `snrl_refresh_token`** | Cookies de sesión que el servidor usa para reconocer su cuenta. No tienen que configurarse manualmente. |
| **Reserva próxima** | Reserva pendiente o confirmada de los próximos 7 días que aparece en Inicio. |
