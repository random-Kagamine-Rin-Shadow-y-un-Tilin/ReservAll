# Manual de usuario — ReservAll Negocio (panel web / PWA)

**Aplicación:** ReservAll Negocio — panel web progresivo (PWA)
**Versión del producto:** ReservAll · Fase 2
**Fecha del documento:** 27 de noviembre de 2026

---

## Tabla de contenido

1. Acerca de este manual
2. Qué es el panel web de ReservAll
3. Primeros pasos: acceso, registro e ingreso
4. Conocer el panel
5. Instalar la app y recibir avisos
6. Panel general
7. Mi negocio (perfil público)
8. Servicios
9. Personal
10. Horarios
11. Reservas
12. Agenda
13. Clientes
14. Reportes
15. Mi cuenta
16. Categorías (administradores)
17. Preguntas frecuentes y solución de problemas
18. Glosario rápido

---

## 1. Acerca de este manual

Este manual explica cómo usar el **panel web del negocio** de ReservAll desde un navegador de computadora, tablet o teléfono. Está dirigido al **dueño o administrador del negocio**.

Los textos entre comillas («Nuevo servicio», «Guardar cambios», etc.) son **literales**: aparecen exactamente así en la interfaz.

### Convenciones

| Notación | Significado |
|---|---|
| **«Texto entre comillas»** | Etiqueta, botón o mensaje exacto de la interfaz. |
| **Nota** | Información útil para evitar confusiones. |
| **Atención** | Situación que puede afectar la visibilidad del negocio o sus datos. |
| *Itálica* | Valor de ejemplo o concepto del sistema. |

---

## 2. Qué es el panel web de ReservAll

Es la versión de ReservAll para gestionar el negocio desde un navegador. Permite:

- Ver un **panel general** con el estado del negocio y los pasos pendientes.
- Administrar el **perfil público**: imagen, descripción, categoría, contactos, dirección y visibilidad.
- Crear y administrar **servicios**, **personal** y **horarios**.
- Gestionar **reservas** y consultar la **agenda**.
- Consultar **clientes** y **reportes**.
- Editar los datos de la **cuenta** e instalar la aplicación en el dispositivo.

La información se guarda en el servidor, por lo que se necesita conexión a internet para hacer cambios. La agenda y las reservas consultadas quedan guardadas en el dispositivo y se pueden **consultar sin conexión**; los cambios se envían cuando vuelve la conexión.

El acceso está restringido a cuentas con rol de **negocio**. Si se ingresa con otro tipo de cuenta, aparece el mensaje «Acceso denegado» y el botón «Iniciar sesión con otra cuenta».

---

## 3. Primeros pasos: acceso, registro e ingreso

### 3.1 Abrir el panel

Abra en el navegador la dirección del panel de negocio que le haya proporcionado su administrador. La pestaña del navegador se identifica como **«ReservAll · Panel de negocio»**.

Puede usar Chrome, Edge, Firefox o Safari. Si va a instalarlo como aplicación (PWA), le conviene usar Chrome o Edge en computadora, o Safari en iPhone; consulte el apartado 5.

### 3.2 Crear una cuenta de negocio

En la pantalla de ingreso, toque **«Crea tu cuenta de negocio»** (junto a «¿Aún no tienes cuenta?»). Se abre `/register`, con el título **«Crea tu cuenta de negocio»** y el subtítulo «Un solo lugar para tus servicios, tu equipo y tus horarios. Sin tarjeta de crédito.».

El aviso indica: «Estás creando una cuenta de negocio. Podrás administrar tu local desde el panel de ReservAll.»

| Campo | Ejemplo / ayuda |
|---|---|
| **«Nombre completo»** | «Ej. Juan Pérez» |
| **«Correo electrónico»** | «tu@negocio.com» |
| **«Contraseña»** | «Mín. 8 caracteres» |
| **«Confirmar contraseña»** | «Repite la contraseña» |

La ayuda de la contraseña dice: «La contraseña debe tener al menos 8 caracteres e incluir una mayúscula, una minúscula y un número.»

Toque **«Crear cuenta de negocio»**. Posibles avisos:

- «Todos los campos son obligatorios.»
- «Ingresa un correo electrónico válido.»
- «Las contraseñas no coinciden.»
- «No pudimos crear tu cuenta.»

Cuando todo es correcto aparece **«Tu cuenta está lista»** con el texto «Ya puedes iniciar sesión y registrar la información de tu negocio.» y el botón **«Ir a iniciar sesión»**.

> **Nota:** la cuenta se crea siempre con perfil de **negocio**; no hay que elegir un rol.

### 3.3 Iniciar sesión

En `/login` aparece **«Bienvenido de nuevo»** y el subtítulo «Inicia sesión para administrar tu negocio, tu equipo y tu disponibilidad.». En el lado derecho se muestran los beneficios: «Catálogo de servicios claro y ordenado», «Equipo y especialidades en un solo lugar», «Horarios semanales siempre actualizados» y «Preparado para reservas y reportes».

Complete:

- **«Correo electrónico»** — pista «tu@negocio.com».
- **«Contraseña»** — pista «Tu contraseña». El icono de ojo permite «Mostrar contraseña» u «Ocultar contraseña».

Toque **«Entrar al panel»**. Si falta algún dato aparece «Ingresa tu correo y contraseña.»; si las credenciales son incorrectas, «Correo o contraseña incorrectos.» o «No pudimos iniciar sesión.».

Al entrar:

- Una cuenta de **negocio** abre el panel general (`/dashboard`).
- Una cuenta de **administrador** abre la administración de categorías (`/admin/categorias`).
- Con cualquier otro rol se cierra la sesión y aparece «Esta cuenta no tiene acceso al panel de negocio.».

### 3.4 Recuperar la contraseña

1. En `/login`, toque **«¿Olvidaste tu contraseña?»**.
2. En **«Recuperar contraseña»**, escriba su correo y toque **«Enviar código»**. La pantalla indica «Te enviaremos un código de 6 dígitos para restablecer el acceso a tu panel.».
3. Revise su correo. La pantalla muestra el mensaje enviado por el servidor y «El código es válido durante *N* minutos.». En entornos de desarrollo puede verse además «Como el entorno está en modo desarrollo, tu código es ...».
4. Toque **«Ya tengo el código, continuar»**.
5. En **«Nueva contraseña»** complete:

   | Campo | Observación |
   |---|---|
   | **«Correo electrónico»** | Su correo, con pista «tu@negocio.com». |
   | **«Código de verificación»** | 6 dígitos; pista «000000» y ayuda «6 dígitos enviados a tu correo.». |
   | **«Nueva contraseña»** | Mínimo 8 caracteres con mayúscula, minúscula y número. |
   | **«Confirmar contraseña»** | Repita la nueva contraseña. |

6. Toque **«Actualizar contraseña»**. Aparece «Contraseña actualizada. Inicia sesión de nuevo.» y se le lleva al ingreso.

Validaciones: «Ingresa un correo electrónico válido.», «El código debe tener 6 dígitos.», las reglas de contraseña y «Las contraseñas no coinciden.». Si falla: «No pudimos actualizar tu contraseña.». También está el enlace **«Solicitar otro código»**.

### 3.5 Cerrar sesión

Use **«Cerrar sesión»** al pie del menú lateral o en el desplegable de cuenta de la barra superior (junto a «Mi cuenta»). Al cerrar se desactiva la suscripción a notificaciones y se borra la caché offline; al volver a entrar con la misma cuenta se restaura.

---

## 4. Conocer el panel

### 4.1 Menú lateral

El menú de la izquierda se organiza en tres grupos:

| Grupo | Opciones |
|---|---|
| **General** | «Panel» (`/dashboard`), «Mi negocio» (`/negocio`) |
| **Operación** | «Servicios» (`/servicios`), «Personal» (`/profesionales`), «Horarios» (`/horarios`), «Agenda» (`/agenda`), «Reservas» (`/reservas`) |
| **Análisis** | «Clientes» (`/clientes`), «Reportes» (`/reportes`) |

Abajo están «Mi cuenta» (`/perfil`) y «Cerrar sesión». El pie dice «ReservAll · Fase 2». En el teléfono, el menú se abre con el botón «Abrir menú» de la barra superior y se cierra con **«Cerrar»**.

### 4.2 Barra superior

Muestra el título de la sección: «Panel general», «Mi negocio», «Registrar negocio», «Servicios», «Personal», «Horarios», «Agenda», «Reservas», «Clientes», «Reportes» o «Mi cuenta». Debajo aparece el nombre del negocio activo o «ReservAll · Panel de negocio».

Si tiene **más de un negocio**, verá un selector «Seleccionar negocio» para cambiar entre ellos. La elección se recuerda en el navegador. Casi todas las pantallas incluyen además un botón **«Nuevo servicio»** (salvo en la propia pantalla de Servicios).

En el extremo derecho, el desplegable de cuenta muestra «Cuenta de negocio», «Mi cuenta» y «Cerrar sesión».

### 4.3 Estados generales

- Mientras carga la sesión: «Preparando tu panel...».
- Si no hay sesión, el panel redirige a `/login`.
- Si la cuenta no tiene rol de negocio: «Acceso denegado» / «Esta cuenta no tiene permisos para ingresar al panel de negocio.» / botón «Iniciar sesión con otra cuenta».
- Si la dirección no existe: «404» / «Esta página no existe» / «Puede que el enlace haya cambiado o que la sección aún no esté disponible.» / botón «Volver al panel».
- Los formularios y ventanas emergentes se cierran con **Escape**, haciendo clic fuera o con el botón «Cerrar».
- Los campos obligatorios se marcan con `*`.

---

## 5. Instalar la app y recibir avisos

### 5.1 Instalar la PWA

ReservAll puede instalarse como una aplicación en el dispositivo. El nombre completo es **«ReservAll · Panel de negocio»** y el nombre corto «ReservAll». Al abrirla se inicia en `/dashboard` y aparece a pantalla completa, sin las barras del navegador.

Hay dos formas:

- Desde «Mi cuenta» → «Notificaciones y app», toque **«Instalar app»** (solo aparece si el navegador lo permite).
- Si el botón no aparece: «En Chrome o Edge usa el menú del navegador y elige "Instalar aplicación". En iPhone: Compartir → Añadir a pantalla de inicio.»

Cuando ya está instalada, el bloque «App en tu dispositivo» muestra el badge **«Instalada»** y el texto «Ya puedes abrir ReservAll como una app.». La app ofrece accesos directos a «Agenda» y «Reservas» desde el icono instalado.

### 5.2 Trabajar sin conexión

La app guarda en el dispositivo el diseño del panel y las respuestas de consultas recientes (agenda y reservas). Si se queda sin internet verá el banner:

> «Sin conexión. Sigues viendo la agenda y las reservas guardadas en este dispositivo; los cambios se podrán guardar cuando vuelvas a conectarte.»

Si la sección aún no se ha consultado nunca, aparece «Sin conexión. No hay datos guardados para esta sección todavía.». Para que haya datos offline, abra la app con internet al menos una vez y visite agenda y reservas.

Al cerrar sesión se borra la caché guardada.

### 5.3 Avisos de reservas

La app puede enviar notificaciones push cuando llega la hora de una reserva, incluso con la app cerrada. Actívelas desde «Mi cuenta» → «Avisos de reservas» con el botón **«Activar notificaciones»**; consulte el apartado 15.3 para los estados y mensajes.

Si solo concedió permiso al navegador sin activar las push, se programan avisos locales de respaldo para citas que empiezan en las próximas 12 horas: «Tu reserva empieza ahora» / «*cliente* · *servicio* a las *HH:mm*». Las notificaciones push concluidas se muestran como «ReservAll» / «Tienes una reserva próxima.» y al tocarlas abren la agenda.

---

## 6. Panel general

La ruta es `/dashboard` y el título de la barra superior es **«Panel general»**. Es la pantalla de bienvenida: muestra un encabezado con la fecha («Viernes, 27 de noviembre»), el saludo «Hola, *nombre*» y el texto «Este es el estado de tu negocio y los siguientes pasos para tenerlo listo.».

Botones del encabezado: **«Ver reportes»** y **«Nuevo servicio»**.

### 6.1 Si aún no hay negocio

Cuando la cuenta no tiene ningún negocio registrado aparece:

- «Primer paso» / «Bienvenido a ReservAll» / «Registra tu negocio para comenzar a organizar servicios, personal y horarios.»
- Una tarjeta «Aún no tienes un negocio» con el texto «Crea tu perfil de negocio y empieza a configurar tu catálogo y disponibilidad.»
- El botón **«Registrar mi negocio»**.

### 6.2 Tarjeta del negocio

Muestra la imagen de portada (o un icono), el nombre, la categoría y la descripción. Si no hay descripción, indica «Agrega una descripción para tu negocio.». Dos datos resumen: **«Perfil»** (porcentaje de completitud) y **«Equipo»** (número de profesionales).

### 6.3 Métricas principales

Cuatro tarjetas que se pueden abrir con un clic:

| Tarjeta | Qué muestra | Al abrirla |
|---|---|---|
| **«Reservas hoy»** | Reservas de hoy excepto canceladas; debajo indica cuántas hay en los próximos 7 días. | `/reservas` |
| **«Por confirmar»** | Reservas pendientes entre las próximas. | `/reservas` |
| **«Ingresos 30 días»** | Ingresos de los últimos 30 días; debajo, las citas completadas. | `/reportes` |
| **«Perfil completo»** | Porcentaje y número de pasos completados de 7. | `/negocio` |

> **Nota:** el bloque «Por confirmar» solo considera las cuatro primeras reservas próximas.

### 6.4 «Tu semana»

Muestra el horario configurado para cada día de Lunes a Domingo. Si hay turno, se ve el rango `HH:MM – HH:MM`; si no, el badge **«Cerrado»**. El día actual aparece resaltado. El botón **«Gestionar»** abre `/horarios`.

### 6.5 «Próximas reservas»

Lista de hasta cuatro citas pendientes o confirmadas de los próximos 7 días. Cada fila muestra fecha corta (p. ej. «27 nov»), hora, cliente, servicio (y profesional si aplica) y un badge de estado («Pendiente», «Confirmada»). El enlace **«Ver agenda»** abre `/reservas`.

Si no hay citas: «No tienes citas próximas. Cuando tus clientes reserven, aparecerán aquí.» y el botón **«Abrir agenda»**.

### 6.6 «Completa tu perfil»

Barra de progreso con el texto «*N* de 7 pasos completados» y una lista de tareas. Cada tarea lleva a la pantalla correspondiente y aparece tachada cuando ya está lista:

1. «Información general del negocio» → `/negocio`
2. «Imagen de portada» → `/negocio`
3. «Formas de contacto» → `/negocio`
4. «Dirección del local» → `/negocio`
5. «Al menos un servicio» → `/servicios`
6. «Personal del negocio» → `/profesionales`
7. «Horario semanal» → `/horarios`

### 6.7 «Acciones rápidas» y «Métricas de reservas»

Bajo el título «Acciones rápidas» / «Mantén tu negocio al día» hay accesos a:

- «Agregar un servicio» → `/servicios`
- «Revisar la agenda» → `/reservas`
- «Consultar reportes» → `/reportes`
- «Editar información» → `/negocio`

El bloque «Métricas de reservas» muestra «Hoy», «Pendientes» e «Ingresos 30d», con un enlace «Ver el reporte completo».

Si no hay servicios, aparece «Tu catálogo está vacío» / «Agrega tu primer servicio para que tus clientes puedan reservarlo.» y el botón **«Crear servicio»**.

---

## 7. Mi negocio (perfil público)

La ruta es `/negocio`; la barra superior indica **«Mi negocio»**. El encabezado dice «Perfil público» / «Mi negocio» / «Administra la información que tus clientes verán, tus formas de contacto y tu ubicación.», con el botón **«Editar información»**.

Si no hay negocio: «Todavía no tienes un negocio» / «Registra tu negocio para completar el perfil, contactos y dirección.» / botón **«Registrar negocio»**.

### 7.1 Identidad pública

La tarjeta principal muestra la portada, la imagen del negocio, el nombre, la categoría y la descripción (o «Aún no has agregado una descripción.»). El badge de visibilidad indica **«Visible al público»** u **«Oculto al público»**. Si no se pudo consultar la visibilidad, aparece «Estado no disponible».

### 7.2 Editar información general

El botón **«Editar información»** abre el modal **«Editar información del negocio»**, con el texto «Estos datos se muestran en tu perfil público.»

| Campo | Observación |
|---|---|
| **«Nombre del negocio»** (*) | Ejemplo: «Ej. Barbería Aurora». |
| **«Descripción»** (*) | Área de texto; ejemplo «Describe tu negocio y lo que lo hace especial.» |
| **«Categoría»** (*) | Barbería, Spa, Restaurante, Belleza u Otro. |
| **«Imagen de portada»** | Botón «Subir imagen» o «Cambiar imagen». Formatos JPG, PNG o WEBP, máximo 5 MB. |

Si falta nombre o descripción aparece «El nombre y la descripción son obligatorios.». Si el archivo no es válido: «Formato no permitido. Usa JPG, PNG o WEBP.» o «La imagen no debe superar los 5 MB.».

Botones: **«Cancelar»** y **«Guardar cambios»**. Si falla: «No pudimos actualizar el negocio.»

> **Atención:** no hay una opción para quitar la imagen una vez subida; solo se puede reemplazar.

### 7.3 Formas de contacto

Bloque «Formas de contacto» / «Canales visibles en tu perfil», con el botón **«Agregar»**. Los tipos disponibles son Instagram, Facebook, WhatsApp, TikTok, X / Twitter, Sitio web y Teléfono. Solo se puede registrar **una de cada tipo**; cuando ya están las siete, el botón se deshabilita.

Si no hay contactos: «Sin contactos registrados» / «Agrega redes sociales, teléfono o sitio web.»

Cada contacto muestra su icono, el nombre de la red, el enlace (abre en una pestaña nueva) y botones para **editar** y **eliminar**.

**Modal «Nuevo contacto» / «Editar contacto»:**

- **«Tipo de contacto»** (*): al crear se elige entre las redes que faltan; al editar no se puede cambiar.
- **«URL o dato»** (*): placeholder «https://...», con la ayuda «Ej. https://instagram.com/tu_negocio o +52 555 123 4567».
- Validación: «La URL o dato de contacto es obligatorio.».
- Botones: **«Agregar contacto»** o **«Guardar cambios»**.

Al eliminar, el modal **«Eliminar contacto»** pregunta «¿Eliminar el contacto de *red*? Dejará de mostrarse en tu perfil público.» y ofrece **«Cancelar»** y **«Sí, eliminar»**.

### 7.4 Dirección

Bloque «Dirección» / «Ubicación de tu local», con botón **«Registrar»** o **«Editar»**. Muestra la calle y número, el número interior (si lo hay), ciudad, estado, código postal y país. Incluye el enlace **«Ver en el mapa»**, que abre Google Maps con las coordenadas.

Si no hay dirección: «Sin dirección registrada» / «Registra la ubicación para que tus clientes puedan encontrarte.»

**Modal «Registrar dirección» / «Editar dirección»:**

1. El mapa (OpenStreetMap) muestra el lugar. Si el navegador puede ubicar el dispositivo, se centra ahí; si no, se usa Ciudad de México como referencia.
2. Toque el mapa o arrastre el marcador para fijar el punto. El texto indica: «Toca el mapa o arrastra el marcador para fijar la ubicación.». La dirección se rellena sola a partir de las coordenadas; si falla: «No pudimos obtener la dirección de ese punto. Intenta con otro.»
3. Revise los campos **«Calle»**, **«Ciudad»**, **«Estado»**, **«Código postal»**, **«País»** (por defecto «México»), **«Número exterior»** y **«Número interior»** (opcional).
4. Guarde con **«Guardar dirección»** o **«Guardar cambios»**. Si faltan datos: «Completa los campos obligatorios de la dirección.»

### 7.5 Visibilidad

Bloque «Visibilidad» / «Controla si apareces en el directorio»:

| Estado | Texto | Botón |
|---|---|---|
| Visible | «Tu negocio es visible» / «Los clientes pueden encontrarte en el directorio.» | **«Ocultar»** |
| Oculto | «Tu negocio está oculto» / «Actívalo para que los clientes puedan reservarte.» | **«Publicar»** |
| Sin consulta | «Estado no disponible» / «No pudimos consultar la visibilidad actual.» | Deshabilitado |

### 7.6 Eliminar negocio

La sección **«Zona de riesgo»** explica: «El negocio se desactiva y deja de mostrarse a tus clientes. Tus reservas y datos se conservan.».

El modal **«Eliminar negocio»** pregunta «¿Seguro que quieres eliminar *nombre*? El negocio se desactivará y dejará de aparecer en el directorio y en las búsquedas. Tus reservas y datos se conservan.». Botones: **«Cancelar»** y **«Sí, eliminar negocio»**. Al confirmar, el panel vuelve a `/dashboard`.

> **Atención:** eliminar un negocio no borra su información: solo lo desactiva y lo oculta del directorio.

---

## 8. Servicios

Ruta `/servicios`. Encabezado: «Catálogo» / «Servicios» / «Lo que tus clientes pueden reservar. Agrega servicios con su duración, precio y equipo disponible.», con el botón **«Nuevo servicio»**.

Arriba se muestran los badges «*N* servicios», «*N* activos» y «*N* en el personal». Si no hay servicios: «Todavía no tienes servicios» / «Crea tu primer servicio para que tus clientes sepan qué ofreces.» / botón **«Crear mi primer servicio»**.

Cada tarjeta de servicio muestra:

- Categoría («Servicio», «Paquete», «Consulta» o «Mesa / espacio») y estado («Activo» / «Inactivo»).
- Nombre y descripción (o «Sin descripción.»).
- **«Duración»** (por ejemplo «45 min», «1 h», «1 h 30 min») y **«Precio»** en MXN.
- Sección **«Personal»** con los nombres asignados, o «Sin asignar».
- Botones **«Editar»** y **«Desactivar»** (si está activo) o **«Activar»** (si está inactivo).

Al activar aparece el aviso verde «"*nombre*" ya está activo.»; al desactivar, «"*nombre*" quedó inactivo.».

El modal **«Desactivar servicio»** pregunta «¿Desactivar *nombre*? Dejará de aparecer para que tus clientes lo reserven, pero podrás reactivarlo cuando quieras.». Botones: **«Volver»** y **«Sí, desactivar»**. No existe borrado definitivo desde la interfaz.

### 8.1 Modal de servicio

«Nuevo servicio» o «Editar servicio», con la descripción «Define qué ofreces, cuánto dura y quién puede atenderlo.» / «Actualiza la información, el equipo y la visibilidad del servicio.»

| Campo | Detalle |
|---|---|
| **«Nombre del servicio»** (*) | Ejemplo «Ej. Corte de cabello». |
| **«Descripción»** | Opcional; ayuda «Ayuda a tus clientes a entender qué incluye.» |
| **«Duración (minutos)»** (*) | Por defecto 60; mínimo 5, pasos de 5. |
| **«Precio (MXN)»** (*) | Por defecto 0; mínimo 0, pasos de 0.01. |
| **«Categoría»** | Servicio, Paquete, Consulta o Mesa / espacio. |
| **«Capacidad»** | Por defecto 1; ayuda «Personas que pueden atenderse a la vez.» |
| **«Servicio activo»** | «Tus clientes pueden reservarlo.» / «No aparecerá disponible para reservar.» |
| **«Personal»** | Opcional; seleccione a las personas que atienden el servicio. |

Si no hay personal registrado, aparece «Aún no tienes personal registrado. Podrás asignarlo más adelante.».

Validaciones: «El nombre del servicio es obligatorio.», «La duración debe ser mayor a 0 minutos.», «El precio no puede ser negativo.» y «La cantidad debe ser al menos 1.».

Botones: **«Guardar servicio»** o **«Guardar cambios»**.

---

## 9. Personal

Ruta `/profesionales`. Encabezado: «Equipo» / «Personal» / «Las personas que atienden tus servicios. Podrás asignarlas al crear cada servicio o al editar una reserva.», con el botón **«Agregar personal»**.

Arriba se indican «*N* en activo» y «Se muestran solo los miembros activos del personal». Si no hay personal: «Todavía no tienes personal» / «Agrega a la primera persona de tu personal.»

Cada tarjeta muestra el avatar con iniciales, nombre, especialidad (o «Sin especialidad») y el badge **«Activo»**. Botones: **«Editar»** y **«Desactivar»**.

> **Atención:** «Desactivar» no borra a la persona. El recuadro informativo dice: «Al eliminar a un miembro del personal, su cuenta se marca como inactiva en lugar de borrarse. Dejará de aparecer en este listado, en los servicios nuevos y en las reservas nuevas.»

El modal **«Desactivar personal»** pregunta «¿Seguro que quieres desactivar a *nombre*? Dejará de aparecer en el listado y no podrá asignarse a servicios ni reservas nuevas.». Botones: **«Cancelar»** y **«Sí, desactivar»**.

### 9.1 Modal de personal

«Agregar personal» / «Editar personal»:

- **«Nombre completo»** (*) — ejemplo «Ej. Ana Martínez».
- **«Especialidad»** — ejemplo «Ej. Barbero, estilista, terapeuta, mesero» / «Ej. Especialista en color».

Validación: «El nombre del miembro del personal es obligatorio.». Botones: **«Cancelar»** y **«Agregar personal»** o **«Guardar cambios»**.

> **Nota:** desde esta pantalla no se puede reactivar a una persona desactivada; debe darse de alta de nuevo.

---

## 10. Horarios

Ruta `/horarios`. Encabezado: «Disponibilidad» / «Horarios» / «Define los turnos de atención por día. Puedes tener varios turnos por día siempre que no se solapen, y desactivarlos sin borrarlos.», con el botón **«Añadir turno»**.

El resumen indica cuántos días de 7 están configurados, cuántos turnos hay, si la semana está completa («Semana completa») o cuántos días faltan («Falta 1 día por configurar» / «Faltan *N* días por configurar») y cuántos turnos inactivos hay.

Recuadro informativo: «Un mismo día puede tener mañana y tarde como turnos independientes. Configura la duración del descanso y desactiva un turno para cerrarlo temporalmente sin perderlo.»

Si no hay horarios: «Aún no tienes horarios» / «Registra al menos un día de atención para que tus servicios tengan disponibilidad.» / botón **«Configurar horario»**.

Cada día (Lunes a Domingo) muestra:

- Badge «Abierto», «Cerrado» o «Sin horario»; si es hoy, la etiqueta «Hoy».
- Por turno: rango `apertura – cierre`, badge «Activo» / «Inactivo», y «Descanso: *hora* · *min* min» (o «Descanso: Sin descanso»).
- Botones **«Editar»** y **«Eliminar»** por turno; **«Añadir otro turno»** o **«Configurar *día*»** por día.

Los avisos verdes confirman: «Turno registrado correctamente.», «Turno actualizado correctamente.» y «Turno eliminado correctamente.».

El modal **«Eliminar horario»** pregunta «¿Eliminar el horario del *día*? Ese día quedará cerrado.». Botones: **«Cancelar»** y **«Sí, eliminar»**.

### 10.1 Modal de turno

«Añadir turno» / «Editar turno», con el texto «Puedes registrar varios turnos por día siempre que no se solapen.»

| Campo | Detalle |
|---|---|
| **«Día de la semana»** (*) | Lunes a Domingo. No se puede cambiar al editar. |
| **«Apertura»** (*) | Por defecto 09:00. |
| **«Cierre»** (*) | Por defecto 18:00. |
| **«Hora de descanso»** | Opcional; ayuda «Opcional. Úsala si cierras al mediodía.» |
| **«Duración (min)»** | Por defecto 60; entre 0 y 240, pasos de 5. Ayuda «0 desactiva el descanso.» |
| **«Turno activo (si lo desactivas, no generará disponibilidad)»** | Marcado por defecto. |

Validaciones: «Selecciona un día de la semana.», «La hora de apertura y cierre son obligatorias.», «La hora de apertura debe ser menor que la de cierre.», «La hora de descanso debe estar dentro del horario.» y «La duración del descanso debe estar entre 0 y 240 minutos.»

Botones: **«Guardar turno»** o **«Guardar cambios»**.

---

## 11. Reservas

La ruta es `/reservas`; en la barra superior aparece **«Reservas»**. El encabezado dice «Operación» / «Reservas» y tiene el botón **«Actualizar»**.

La descripción cambia según la pestaña:

- **Agenda:** «Confirma, rechaza o completa las citas de tus clientes. Los ingresos se calculan con las reservas completadas.»
- **Historial:** «Consulta las citas completadas y canceladas, con el motivo de cada rechazo o cancelación.»

### 11.1 Agenda e Historial

Dos pestañas grandes:

| Pestaña | Qué muestra |
|---|---|
| **«Agenda»** | Pestaña inicial. Las citas del negocio. |
| **«Historial»** | Las citas completadas y canceladas, con la fecha de actualización y el motivo. |

Al cambiar de pestaña se restauran los filtros (rango «Todas», sin fechas, estado «Todos los estados»).

### 11.2 Resumen

Cuatro tarjetas arriba de la lista:

- En **Agenda**: «Pendientes» («Por confirmar»), «Confirmadas» («En la agenda»), «Completadas» («Citas atendidas») e «Ingresos» («Reservas completadas»).
- En **Historial**: «Registros» («En el historial»), «Completadas», «Canceladas» («Rechazadas o canceladas») e «Ingresos».

Los totales se calculan sobre **todas** las reservas filtradas, aunque en la lista se vean solo las primeras 50.

### 11.3 Filtros

La tarjeta **«Filtros»** lleva el subtítulo «Encuentra una cita por fecha, estado, personal o cliente.». Si hay filtros activos aparece el botón **«Limpiar»**, que devuelve todo a su estado inicial.

Controles:

- Chips de rango: **«Todas»**, **«Hoy»**, **«Próximos 7 días»** y **«Últimos 30 días»** (en Historial, «Últimos 7 días» en lugar de «Próximos 7 días»).
- Campos **«Desde»** y **«Hasta»**. Si los escribe manualmente aparece el badge **«Rango personalizado»**. Si «Desde» es posterior a «Hasta», el servidor responde «La fecha inicial no puede ser posterior a la final.».
- **«Estado»**: «Todos los estados» o una de las etiquetas de estado. En Historial solo aparecen «Completada» y «Cancelada».
- **«Personal»**: «Todo el personal» o el nombre de un profesional.
- **«Cliente»**: buscador con la pista «Nombre o correo». Busca por nombre o correo mientras escribe (con una pequeña espera).

Los filtros se combinan entre sí y la lista se actualiza sola al cambiar cualquiera de ellos.

### 11.4 Estados de una reserva

| Estado | Significado |
|---|---|
| **«Pendiente»** | Esperando confirmación del negocio. |
| **«Confirmada»** | Cita confirmada con el cliente. |
| **«Completada»** | La cita se atendió y cuenta como ingreso. |
| **«Cancelada»** | La cita se canceló y no cuenta como ingreso. |

Las reservas *pendientes* o *confirmadas* son las activas; las *completadas* o *canceladas* son definitivas y ya no se pueden modificar.

### 11.5 Lista y acciones

En escritorio la tabla tiene las columnas **Fecha y hora**, **Cliente**, **Servicio**, **Personal**, **Estado** y **Acciones**. En el teléfono, cada reserva se muestra como una tarjeta con los mismos datos.

| Estado de la reserva | Botones disponibles |
|---|---|
| **Pendiente** | «Ver detalle», «Editar», «Confirmar», «Rechazar» |
| **Confirmada** | «Ver detalle», «Editar», «Completar», «Cancelar» |
| **Completada / Cancelada** | Solo «Ver detalle» |

> **Nota:** «Editar» en una reserva sirve para **asignar profesional**; no cambia la fecha ni el servicio.

**Cambiar el estado.** Al confirmar, completar, rechazar o cancelar se abre un diálogo de confirmación con el cliente, la fecha y la hora. Si el destino es *cancelada* o *rechazada*, aparece el campo **«Motivo del rechazo»** o **«Motivo de la cancelación»** (opcional, hasta 500 caracteres), con la ayuda «Opcional. Se guardará en la reserva y podrás consultarlo en el historial.» y el ejemplo «Ej. No hay disponibilidad en ese horario».

El botón final puede decir **«Sí, confirmar»**, **«Sí, completar»**, **«Sí, rechazar»** o **«Sí, cancelar»**; el otro botón es **«Volver»**. El aviso verde confirma: «Reserva confirmada correctamente.», «Reserva completada correctamente.», «Reserva rechazada correctamente.» o «Reserva cancelada correctamente.». Si falla: «No pudimos actualizar la reserva.» o el motivo que envía el servidor.

> **Nota:** en esta versión, los diálogos para rechazar o cancelar pueden mostrar el título genérico **«Actualizar reserva»**; el botón de confirmación sí indica la acción correcta.

**Asignar profesional.** El modal **«Editar reserva»** dice «Asigna quién atenderá la cita.» y muestra el servicio, el cliente, la fecha y la hora. En **«Personal»** elija «Sin asignar» o a un miembro del equipo; la ayuda indica «Si el cliente no eligió a nadie, asigna aquí al miembro del personal que atenderá la cita.». Guarde con **«Guardar cambios»**. El aviso será «Reserva asignada a *nombre*.» o «Reserva actualizada correctamente.».

Si no hay personal, aparece «Todavía no tienes personal registrado. Agrega personal para poder asignarlo a las reservas.» con el enlace **«Agrega personal»**.

**Detalle.** El modal **«Detalle de la reserva»** muestra el servicio, la fecha larga, el horario, el badge de estado y seis tarjetas: **Cliente**, **Correo**, **Personal**, **Duración**, **Precio** y **Solicitada**. Añade «Comentario del cliente» si existe, «Motivo de rechazo o cancelación» en rojo si aplica y «Última actualización: *fecha*». En las reservas activas incluye los botones «Editar reserva», «Rechazar solicitud» / «Cancelar cita» y «Confirmar cita» / «Marcar completada».

Si no hay resultados en Agenda: «No hay reservas con estos filtros» / «Cuando tus clientes reserven, sus citas aparecerán aquí. También puedes ampliar el rango de fechas.». En Historial: «Todavía no hay historial» / «Las citas completadas y canceladas aparecerán aquí con su fecha de actualización.».

### 11.6 Avisos de reservas

En esta pantalla (y en Agenda) se programan avisos **locales** del navegador para las reservas pendientes o confirmadas que empiezan en las próximas 12 horas, pero solo si ha concedido el permiso de notificaciones y **no** ha activado las notificaciones push desde «Mi cuenta». El aviso dice «Tu reserva empieza ahora» y «*cliente* · *servicio* a las *HH:mm*».

> **Nota:** para recibir avisos incluso con la app cerrada, active las push en «Mi cuenta» → «Avisos de reservas» (apartado 15.3).

---

## 12. Agenda

La ruta es `/agenda`. El encabezado dice «Disponibilidad» / «Agenda» / «Consulta tus días de atención, tus reservas y bloquea fechas u horarios completos.», con los botones **«Actualizar»** y **«Nuevo bloqueo»**.

### 12.1 Resumen y rango

Cuatro tarjetas: **Reservas** («En el rango visible»), **Días abiertos** («Con atención disponible»), **Días bloqueados** («Cerrados por ti») y **Días cerrados** («Sin horario configurado»).

La tarjeta **«Rango y filtros»** indica «Elige las fechas y el equipo para calcular la disponibilidad.» y ofrece:

- Chips **«Hoy»**, **«7 días»**, **«14 días»** y **«30 días»** (por defecto, hoy a hoy + 6 días).
- Botones **«◀»** («Rango anterior») y **«▶»** («Rango siguiente»): desplazan el rango 7 días.
- Campos **«Desde»**, **«Hasta»**, **«Servicio»** («Ajusta la duración de los espacios.», solo servicios activos) y **«Personal»**.

> **Atención:** el rango no puede superar los 62 días; si excede ese límite aparece «El rango no puede superar los 62 días.».

### 12.2 Tarjetas por día

La agenda es una cuadrícula de tarjetas, una por día. Cada una muestra:

- Día y fecha, con el badge **«Bloqueado»**, **«Abierto»** o **«Cerrado»**.
- El horario `HH:mm – HH:mm`, el descanso («Descanso: *HH:mm*») o «Sin horario configurado».
- **«Reservas (n)»**: hora, cliente, servicio y estado de cada cita.
- **«Bloqueos»**: «Día completo» o el rango `HH:mm – HH:mm`, con el motivo y un botón **«Eliminar bloqueo»**.
- **«Disponibilidad»**: horarios libres como chips verdes (máximo 8, con «+*N*» si hay más), o uno de estos mensajes: «Día bloqueado por el negocio.», «No hay espacios disponibles.», «Día cerrado.» o «Todos los espacios están ocupados.».
- Botones **«Bloquear día»** y **«Bloquear horario»**, deshabilitados si el día ya está bloqueado.

### 12.3 Crear y eliminar bloqueos

El botón **«Nuevo bloqueo»** abre el modal **«Bloquear día completo»** con la fecha de hoy; desde una tarjeta se puede abrir **«Bloquear día»** o **«Bloquear horario»**. En ambos casos aparece el texto «Los clientes no podrán reservar dentro del bloqueo.»

1. Campo **«Fecha»** (obligatorio, no puede ser anterior a hoy).
2. Elija **«Día completo»** u **«Horario específico»**.
3. Si eligió horario, indique **«Hora de inicio»** (por defecto 09:00) y **«Hora de fin»** (10:00).
4. Escriba un **«Motivo»** opcional (máximo 255 caracteres): «Opcional. Solo lo verás tú.», p. ej. «Ej. Vacaciones, capacitación, mantenimiento...».
5. Toque **«Crear bloqueo»**.

Validaciones: «Selecciona una fecha para el bloqueo.», «Indica la hora de inicio y la hora de fin.» y «La hora de inicio debe ser menor que la hora de fin.».

Avisos de éxito: «Día bloqueado correctamente.» u «Horario bloqueado correctamente.». El servidor puede responder «No se puede bloquear una fecha pasada.», «Ya existe un bloqueo que se solapa con ese horario.» o «No se puede bloquear: hay *N* reserva(s) activa(s) en ese horario. Cancélalas o reubícalas primero.».

Para quitar un bloqueo, use su botón de basura. El modal **«Eliminar bloqueo»** pregunta «¿Eliminar el bloqueo del *fecha* (*rango*)? El horario volverá a estar disponible.» con botones **«Volver»** y **«Sí, eliminar»**. Éxito: «Bloqueo eliminado correctamente.».

Si no hay días: «No hay días en este rango» / «Ajusta las fechas para consultar la agenda de tu negocio.», con el botón **«Ver los próximos 7 días»**.

---

## 13. Clientes

La ruta es `/clientes`. El encabezado dice «Relaciones» / «Clientes» / «Las personas que han reservado en tu negocio, con su historial, gasto acumulado y servicio favorito.», con el botón **«Actualizar»**.

Cuatro tarjetas de resumen: **Clientes** («Con al menos una reserva»), **Reservas** («Historial acumulado»), **Recurrentes** («3 reservas o más») y **Ingresos** («Citas completadas»).

> **Nota:** las métricas se calculan con los primeros 50 clientes devueltos por el servidor, no con todos.

### 13.1 Directorio

La tarjeta **«Directorio»** indica «*N* cliente(s) registrado(s)» (o «encontrado(s)» si hay búsqueda) y tiene un buscador con la pista **«Buscar nombre o correo»**.

En escritorio, la tabla muestra **Cliente**, **Reservas** (con «*N* completadas»), **Última visita**, **Gasto acumulado**, **Servicio favorito** (o «Sin datos») y el botón **«Ver historial»**. En el teléfono se muestran tarjetas con «Reservas», «Gastado», «Última» y el mismo botón.

### 13.2 Historial del cliente

El botón **«Ver historial»** abre el modal **«Historial del cliente»**: avatar, nombre, correo y el badge **«Cliente frecuente»** si tiene 3 o más reservas (si no, «Cliente»). Muestra cuatro métricas —**Reservas**, **Completadas**, **Canceladas** y **Gastado**— y la sección **«Reservas»** con cada cita (servicio, fecha, hora, precio y estado). Si no hay reservas: «Este cliente no tiene reservas registradas.».

Si no hay clientes: «Aún no tienes clientes» / «Cuando tus clientes hagan su primera reserva aparecerán aquí automáticamente.» y el botón **«Ver agenda»**. Si la búsqueda no encuentra nada: «Sin coincidencias» / «Prueba con otro nombre o correo.» y **«Limpiar búsqueda»**.

> **Nota:** desde esta pantalla no se puede exportar la información.

---

## 14. Reportes

La ruta es `/reportes`. El encabezado dice «Análisis» / «Reportes» / «Una lectura clara de tus ingresos, la demanda por día y el rendimiento de tu equipo.», con los botones **«Actualizar»** y **«Exportar CSV»**.

### 14.1 Periodo

La tarjeta **«Periodo»** muestra el rango y el badge «*N* días». Los chips disponibles son **«7 días»**, **«30 días»** (por defecto), **«90 días»**, **«Este mes»** y **«Mes anterior»**. También puede usar los campos **«Desde»** y **«Hasta»**; en ese caso aparece «Rango personalizado». El servidor limita el rango a 366 días: «El rango no puede superar los 366 días.».

### 14.2 Indicadores principales

Cinco tarjetas con su comparación frente al periodo anterior inmediatamente anterior de igual duración:

| Indicador | Pista | Comparación |
|---|---|---|
| **Reservas** | «En el periodo» | Porcentaje vs. periodo anterior. |
| **Ingresos** | «Reservas completadas» | Porcentaje. |
| **Ticket promedio** | «Por cita completada» | Porcentaje. |
| **Cancelación** | «Sobre el total de citas» | Puntos porcentuales; bajar es bueno. |
| **Clientes** | «Personas atendidas» | Porcentaje. |

Los textos de comparación son «Sin datos comparables», «Sin periodo anterior comparable», «Sin cambios vs. periodo anterior» o «+*X.X*% vs. periodo anterior» / «-*X.X*% vs. periodo anterior» (con flecha y color según mejora o empeoramiento).

### 14.3 Visualizaciones

Los gráficos se dibujan como barras dentro de la propia página; no hay tablas en esta pantalla.

- **«Actividad diaria»**: barras por día con el selector **«Reservas»** / **«Ingresos»**. Debajo se indica «Reservas totales» y «Completadas», o «Ingresos completados», y «Máximo: *n*». Al pasar el cursor se ve «*fecha*: *n* reservas · *n* completadas · *$monto*».
- **«Demanda por día»**: barras de Lunes a Domingo con total e ingresos.
- **«Horas con más demanda»**: filas `HH:00`. Si no hay datos: «Aún no hay suficientes reservas para calcular horarios.».
- **«Servicios más solicitados»**: ranking numerado con reservas e ingresos. Vacío: «No hay servicios con reservas en este periodo.».
- **«Rendimiento del equipo»**: ranking por profesional. Vacío: «Asigna personal a las reservas para ver su rendimiento.».
- **«Distribución por estado»**: cuatro tarjetas con el porcentaje de Pendiente, Confirmada, Completada y Cancelada.

### 14.4 Exportar CSV

El botón **«Exportar CSV»** descarga un archivo llamado `reporte-reservall-{desde}-{hasta}.csv` con:

1. `Reporte de reservas - ReservAll` y el periodo.
2. Totales: reservas, completadas, canceladas, pendientes, confirmadas, ingresos, ticket promedio, tasa de cancelación y clientes únicos.
3. Un bloque diario: fecha, reservas, completadas, canceladas e ingresos.
4. Un bloque por servicio y otro por personal con reservas, completadas e ingresos.

Si no hay reservas en el periodo: «Sin actividad en este periodo» / «No hay reservas registradas para estas fechas. Prueba con un rango más amplio para ver tus métricas.» y el botón **«Ver últimos 90 días»**. Si falla: «No pudimos generar el reporte.» con **«Reintentar»**.

---

## 15. Mi cuenta

Ruta `/perfil`; barra superior **«Mi cuenta»**. Encabezado: «Cuenta» / «Mi cuenta» / «Los datos de la persona que administra el negocio en ReservAll.»

### 15.1 Datos de la cuenta

Muestra el avatar con la inicial del nombre, el nombre (o «Propietario») y el badge **«Cuenta de negocio»**. Dos tarjetas: **«Correo electrónico»** y **«Negocios»** (cantidad). Tras guardar cambios aparece «Tus datos se actualizaron correctamente.»

Botones: **«Editar mis datos»** y **«Cerrar sesión»**.

El modal «Editar mi perfil» indica «El cambio de correo o contraseña requiere tu contraseña actual.» e incluye **«Nombre»**, **«Correo electrónico»** y el apartado **«Cambiar contraseña (opcional)»** con «Contraseña actual», «Nueva contraseña» y «Confirmar contraseña». La nueva contraseña debe tener al menos 8 caracteres, una mayúscula, una minúscula y un número.

Posibles avisos: «El nombre debe tener al menos 2 caracteres.», «Ingresa un correo electrónico válido.», «La contraseña actual es obligatoria para cambiar la contraseña.», «Las contraseñas nuevas no coinciden.», «La contraseña actual es obligatoria para cambiar el correo.» y «No hay cambios para guardar.».

### 15.2 Negocio activo

Bloque «Negocio activo» / «El local que estás administrando». Muestra la imagen, nombre y descripción del negocio seleccionado, con el enlace **«Ver perfil del negocio»**. Si no hay negocio: «Sin negocio seleccionado» y el enlace **«Registrar un negocio»**.

### 15.3 Notificaciones y app

Bloque «Notificaciones y app» / «Instala ReservAll y recibe avisos cuando empiece una reserva».

**«App en tu dispositivo»:** explica que «La agenda y las reservas quedan guardadas para consultarlas sin internet.»

- Si ya está instalada: badge **«Instalada»** y «Ya puedes abrir ReservAll como una app.».
- Si el navegador lo permite: botón **«Instalar app»**.
- Si no: «En Chrome o Edge usa el menú del navegador y elige "Instalar aplicación". En iPhone: Compartir → Añadir a pantalla de inicio.»

**«Avisos de reservas»:** «Recibe una notificación push cuando llegue la hora de una reserva, incluso con la app cerrada.» El badge puede decir **«Activadas»**, **«Desactivadas»**, **«Bloqueadas»** o **«No disponibles»**.

- Si están activadas: botones **«Probar aviso»** y **«Desactivar»**.
- Si no: botón **«Activar notificaciones»** (deshabilitado si están bloqueadas o no son compatibles).
- Ayudas: «Este navegador no soporta notificaciones push. En iPhone, instala primero la app desde Compartir.» o «Permite las notificaciones desde los ajustes del sitio en tu navegador y vuelve a intentarlo.»

Mensajes: «Notificaciones activadas. Te avisaremos cuando empiece una reserva.», «El navegador bloqueó las notificaciones. Actívalas desde los ajustes del sitio.», «Notificaciones desactivadas en este dispositivo.» y «Notificación de prueba enviada. Revisa tu bandeja del sistema.»

---

## 16. Categorías (administradores)

La ruta es `/admin/categorias` y solo está disponible para cuentas con rol de **administrador**. No forma parte del menú del panel de negocio: al entrar como administrador desde el ingreso se abre directamente esta pantalla, con su propia cabecera «Administración», el correo del usuario y el botón **«Salir»**.

El encabezado dice «HU_14 · Administración» / **«Categorías»** y la descripción «Clasifica los negocios del catálogo. Al desactivar una categoría, sus negocios dejan de mostrarse en el catálogo y el mapa público.». Botón: **«Nueva categoría»**.

### 16.1 Listado

La tarjeta **«Listado de categorías»** tiene la casilla **«Incluir inactivas»** para mostrar también las desactivadas. Si no hay categorías: «No hay categorías» / «Crea la primera categoría para organizar el catálogo.».

Las columnas son **Nombre**, **Descripción**, **Negocios**, **Estado** y **Acciones**. El estado puede ser «Activa» o «Inactiva» y las acciones son «Editar», «Desactivar» / «Activar» y «Eliminar».

> **Atención:** desactivar una categoría hace que sus negocios dejen de mostrarse en el catálogo público y en el mapa. El aviso confirma: «Categoría desactivada. Ya no aparecerá en el catálogo público.».

### 16.2 Crear o editar una categoría

El modal **«Nueva categoría»** o **«Editar categoría»** tiene:

- **«Nombre»** — ejemplo «Ej. Salud y belleza»; entre 2 y 100 caracteres.
- **«Descripción»** — ejemplo «Descripción opcional»; máximo 500 caracteres.
- Casilla **«Categoría activa»**.

Botones: **«Cancelar»** y «Crear categoría» o «Guardar cambios». Validaciones: «El nombre debe tener entre 2 y 100 caracteres.» y «La descripción no puede superar los 500 caracteres.». Mensajes: «Categoría creada correctamente.» o «Categoría actualizada correctamente.».

### 16.3 Eliminar una categoría

El modal **«Eliminar categoría»** avisa:

- «Tiene negocios asociados, por lo que quedará desactivada en lugar de eliminarse.», o
- «Esta acción no se puede deshacer.»

Botón de confirmación: **«Confirmar»**. Si falla: «No pudimos eliminar la categoría.».

---

## 17. Preguntas frecuentes y solución de problemas

| Situación | Qué hacer |
|---|---|
| **Me piden iniciar sesión al abrir una sección** | La sesión se guarda solo en el navegador. Vuelva a entrar en `/login` con su correo y contraseña. |
| **Aparece «Acceso denegado»** | Su cuenta no tiene rol de negocio. Cierre sesión e ingrese con la cuenta de negocio. Si es administrador, use el acceso a `/admin/categorias`. |
| **Todas las secciones piden «Primero registra tu negocio»** | Cree el negocio desde «Registrar mi negocio» en el panel general o en `/negocio/registrar`. Después complete perfil, servicios, personal y horarios. |
| **Mi negocio no aparece en el directorio de clientes** | En «Mi negocio» → «Visibilidad», compruebe que diga «Tu negocio es visible». Si dice «Tu negocio está oculto», toque **«Publicar»**. |
| **La visibilidad dice «Estado no disponible»** | No se pudo consultar el directorio público. Compruebe su conexión y vuelva a cargar la página; el botón permanecerá deshabilitado hasta que se pueda consultar. |
| **Un servicio no aparece para los clientes** | En «Servicios», active el servicio con el botón **«Activar»**. Los inactivos muestran el badge «Inactivo». |
| **No puedo asignar a una persona a un servicio o reserva** | Solo el personal activo puede asignarse. En «Personal», compruebe que aparece en la lista con el badge «Activo». |
| **No hay disponibilidad en la agenda** | Revise «Horarios»: el día debe mostrar «Abierto» y el turno debe estar activo. Compruebe también que no haya un bloqueo en esa fecha. |
| **El servidor dice «El rango no puede superar los 62 días»** | Acorte el rango en «Agenda». En «Reportes» el límite es de 366 días. |
| **No puedo bloquear un horario con reservas** | Cancele o reubique primero las reservas activas de ese horario; el sistema lo indica en el mensaje de error. |
| **Aparece el banner «Sin conexión»** | Siga consultando agenda y reservas guardadas. Los cambios se enviarán al volver a conectarse. Si falta una sección, ábrala una vez con internet. |
| **No llegan avisos de reservas** | En «Mi cuenta» → «Avisos de reservas», compruebe que el badge diga «Activadas». Si dice «Bloqueadas», permita notificaciones en los ajustes del sitio. En iPhone, instale primero la app desde «Compartir → Añadir a pantalla de inicio». |
| **El navegador no ofrece «Instalar app»** | Use el menú del navegador: «Instalar aplicación» en Chrome o Edge, o «Compartir → Añadir a pantalla de inicio» en iPhone. |
| **Una ventana emergente no se cierra** | Las ventanas se cierran con **Escape**, haciendo clic fuera o con el botón «Cerrar». Mientras se guarda una acción, permanecen bloqueadas. |
| **Aparece «Reintentar» en una pantalla** | La consulta falló. Toque **«Reintentar»**; si persiste, revise su conexión. |
| **Aparece «404 — Esta página no existe»** | La dirección cambió o la sección no está disponible. Toque **«Volver al panel»**. |

---

## 18. Glosario rápido

| Término | Significado |
|---|---|
| **PWA** | Aplicación web que se puede instalar en el dispositivo y consultar sin conexión. |
| **Servicio activo / inactivo** | Un servicio inactivo no aparece para que los clientes lo reserven; se puede reactivar. |
| **Turno activo** | Horario que genera disponibilidad; desactivarlo cierra el turno sin borrarlo. |
| **Personal activo / inactivo** | Solo el personal activo puede asignarse a servicios y reservas nuevas. |
| **Visible al público** | El negocio aparece en el directorio y los clientes pueden reservarlo. |
| **Eliminar negocio** | Desactivación lógica: el negocio deja de mostrarse pero se conservan sus datos y reservas. |
| **Perfil completo** | Porcentaje de los 7 pasos de configuración terminados. |
