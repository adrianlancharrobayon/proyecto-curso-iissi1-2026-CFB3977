# Tienda de videojuegos digitales

## Miembros del grupo L6-Grupo-1

1. Lancharro Bayón, Adrián
2. Ortega Moyano, Guillermo
3. Arroyo Sánchez, Jesús
4. Garrido Enríquez, Juan Luis

## 1. Introducción al problema

En una época en la que el formato físico está perdiendo fuerza frente al digital, hemos decidido crear una página en la cual la venta de videojuegos online sea lo más sencilla posible y así facilitar a nuestros usuarios la compra de videojuegos.

Vamos a crear una plataforma de venta de videojuegos digitales segura y de confianza que permita a los usuarios adquirir sus juegos en el momento, para diferentes plataformas y a unos precios competitivos. Tendremos un sistema de reseñas mediante el cual los usuarios de esta página que ya los hayan probado puedan valorarlos, y así, recomendarlos a otros usuarios. Además, aplicaremos descuentos en épocas de alta demanda (Navidad, Black Friday, ofertas de verano...). Nuestra plataforma permitirá al usuario realizar una compra segura, generando una factura de venta que justifique correctamente cualquier reembolso posterior. Queremos que a cada usuario se le recomienden los juegos según sus géneros preferidos en base a los datos que recojamos.

Esperamos que la plataforma crezca en usuarios y ofrecer a nuestro público no solo comprar sus juegos favoritos y deseados al momento, sino también conocer nuevos títulos relacionados que puedan satisfacer aún más horas de entretenimiento. Además, queremos ofrecer un servicio de suscripción anual, a un precio de 50€, donde los clientes obtendrán distintas ventajas.

## 2. Glosario de términos

- PVP: Precio de Venta al Público
- DLC: Contenido Descargable (Downloadable Content en inglés). Se trata de contenido adicional para un videojuego que se publica por internet después del lanzamiento del juego principal.
- PEGI: Información Paneuropea de Juegos (Pan European Game Information, en inglés). Es el sistema europeo de clasificación por edades y contenidos para videojuegos y software de entretenimiento

## 3. Visión general del sistema

### 3.1. Requisitos generales

#### R.G.01 Gestión de usuarios
Como administrador del sistema

quiero poder gestionar los usuarios

para tener un control de la plataforma

#### R.G.02 Gestión de devoluciones
Como administrador del sistema

quiero poder gestionar las devoluciones

para evitar posibles estafas

#### R.G.03 Gestión de pedidos
Como cliente

quiero poder gestionar mis pedidos

para revisar mis compras

#### R.G.04 Gestión de productos
Como administrador del sistema 

quiero gestionar los productos

para tener un catálogo actualizado.

#### R.G.05 Gestión de suscripciones
Como cliente

quiero poder gestionar mis suscripciones

para poder cancelarlas o activarlas cuando quiera

### 3.2. Usuarios del sistema
- Cliente
- Administrador del sistema

## 4. Catálogo de requisitos

### 4.1. Requisitos funcionales

#### R.F.01.1 Listado de usuarios
Como administrador del sistema 

quiero poder acceder a un listado de usuarios ordenados mensualmente

para saber las altas de este mes.
 
**Prueba de aceptación**
- Al acceder como Administrador, en el menú lateral debe existir un botón llamado "Gestión de Usuarios". Al pulsarlo, debe cargar una pantalla con una tabla de datos que muestre la columna: email.
- Debe existir un menú desplegable (filtro) llamado "Filtrar por mes". Al seleccionar un mes (ej. Diciembre), la tabla debe actualizarse automáticamente para mostrar solo las altas de ese mes.

#### R.F.01.2 Creación de usuarios
Como administrador del sistema

quiero poder añadir y crear nuevos usuarios

para que queden registrados en el listado.

**Prueba de aceptación**
- Debe haber un botón llamado "Añadir Nuevo Usuario". Al pulsarlo, se debe abrir una ventana emergente pidiendo: email, contraseña y tipo de usuario (cliente o administrador del sistema). Según el tipo, pedirá también el nombre y, si es cliente, la edad. Al rellenar los datos y pulsar el botón "Guardar", debe aparecer una notificación verde indicando "Usuario creado con éxito". 

#### R.F.01.3 Edición de usuarios
Como administrador del sistema 

quiero poder editar un usuario

para tener actualizados sus datos personales.

**Prueba de aceptación**
- En cada fila de la tabla del listado de usuarios, debe haber un botón(Editar). Al pulsarlo, se abrirá el mismo formulario de creación, pero con los datos actuales del usuario ya precargados.
- Al modificar cualquier campo (por ejemplo, cambiar el correo) y pulsar en el botón "Actualizar", la ventana se cerrará, la tabla se refrescará mostrando el nuevo dato y saldrá un aviso: "Usuario actualizado correctamente".

#### R.F.01.4 Borrado de usuarios
Como administrador del sistema

quiero poder eliminar usuarios

para que desaparezcan del listado.

**Prueba de aceptación**
- En la tabla de usuarios, junto al botón de editar, debe haber un botón (Eliminar). Al pulsarlo, aparecerá una ventana emergente de confirmación con el texto: "¿Estás seguro de que deseas eliminar a este usuario permanentemente?" con dos botones: "Cancelar" y "Sí, eliminar".
- Al pulsar "Sí, eliminar", la ventana se cierra, el usuario desaparece de la tabla y se muestra un mensaje de confirmación "Usuario eliminado".

#### R.F.02.1 Listado de devoluciones
Como administrador del sistema 

quiero tener un listado de devoluciones mensuales

para poder gestionar las devoluciones del mes.

**Prueba de aceptación**
- El Administrador tendrá una pestaña en su panel de control llamada "Devoluciones". Al hacer clic, se mostrará una tabla con: cliente,pedido,motivo, estado y fecha. 

#### R.F.02.2 Creación de devoluciones
Como administrador del sistema

quiero añadir las nuevas devoluciones

para que queden registradas en el listado.

**Prueba de aceptación**
- En el panel del Cliente, dentro de sus pedidos, habrá un botón "Solicitar Devolución". Al pulsarlo, aparecerá un formulario donde el cliente debe escribir el motivo. Al pulsar "Enviar Solicitud", la devolución quedará en estado "Pendiente".
- El Administrador, desde su panel de devoluciones, verá aparecer esta nueva solicitud automáticamente en el listado para poder gestionarla.

#### R.F.02.3 Edición de devoluciones
Como administrador del sistema

quiero poder gestionar las devoluciones

para tener actualizado el listado.

**Prueba de aceptación**
- El Administrador, al entrar en una devolución de la lista (botón "Gestionar"), verá la pantalla de detalles de la devolución. Aquí habrá un menú desplegable para cambiar el estado a "Aprobada" o "Rechazada".
- Al seleccionar "Aprobada" y hacer clic en el botón "Guardar cambios", el sistema debe generar automáticamente el reembolso al cliente y enviar un correo electrónico de confirmación de devolución.

#### R.F.02.4 Borrado de devoluciones
Como administrador del sistema

quiero borrar las devoluciones no efectuadas

para que no aparezca en el listado.

**Prueba de aceptación**
- Para las devoluciones marcadas como "Rechazadas", el Administrador tendrá un botón de "Eliminar registro".
- Al pulsarlo, saltará una confirmación "¿Desea borrar este registro de devolución?". Al aceptar, la fila desaparecerá del listado principal para limpiar la vista.

#### R.F.03.1 Listado de pedidos
Como cliente

quiero poder acceder a mi lista de pedidos

para poder gestionar mis compras.
 

**Prueba de aceptación**
- El Cliente tendrá un icono de perfil en la cabecera de la web. Al desplegarlo y pulsar en "Mis Pedidos", se abrirá una pantalla con el historial de compras (pedidos) mostrando productos, importe y fecha.
- Si el cliente nunca ha comprado nada, en lugar de la tabla debe aparecer un mensaje: "Aún no tienes pedidos" y un botón grande que diga "Ir a la tienda".


#### R.F.03.2 Creación de pedidos
Como cliente 

quiero poder crear un pedido

para hacer una compra.

**Prueba de aceptación**
- En el Carrito de compra, al pulsar el botón "Finalizar Compra", el usuario pasará a una pantalla de pasarela de pago. Tras introducir sus datos y pulsar "Pagar", si el pago es correcto, será redirigido a una pantalla de "¡Gracias por tu compra!" y se generará la factura.
- Se deben aplicar las reglas de negocio R.N.01. Si el carrito incluye un juego PEGI 18 y la edad del cliente indica que es menor de edad, el botón "Pagar" se desactivará y saldrá un aviso: "No tienes edad suficiente para comprar uno de los artículos".

#### R.F.03.3 Borrado de pedidos
Como cliente

quiero poder borrar mis pedidos

para gestionar mis compras.

**Prueba de aceptación**
- Al borrar un pedido tras confirmar la acción, este desaparece de la lista del cliente.
- Si se cancela la confirmación, el pedido permanece en la lista sin cambios.
- Un cliente no puede borrar pedidos de otros clientes.

#### R.F.04.1 Listado de productos
Como administrador del sistema

quiero acceder al listado de productos disponibles

para ofrecerlos en la plataforma.

**Prueba de aceptación**
- El Administrador entra en la pestaña "Catálogo de Videojuegos". Verá una vista de cuadrícula/tabla con PEGI, tipo producto, nombre, precio,género y plataforma. 
- Debe haber una barra de búsqueda en la parte superior para encontrar juegos rápidamente escribiendo su título.

#### R.F.04.2 Creación de productos
Como administrador del sistema

quiero poder subir productos nuevos que ofrezcamos

para tener nuestra plataforma actualizada.

**Prueba de aceptación**
- Botón "Añadir Nuevo Juego". Abre una pantalla con un formulario detallado para subir nombre, precio, etc. Al pulsar "Publicar", el juego aparece instantáneamente en la tienda del cliente.
- Si el administrador intenta poner un precio de venta menor  o igual a cero, el sistema bloqueará el guardado indicando: "El PVP no puede generar pérdidas".

#### R.F.04.3 Edición de productos
Como administrador del sistema

quiero poder asignarle un género y un tipo de producto a los productos

para que los usuarios los encuentren fácilmente.

**Prueba de aceptación**
- En el catálogo del administrador, al pulsar sobre un juego, se abrirá su ficha editable. Debe haber un desplegable para "Género" (Acción, RPG, Deportes) y otro para "Plataforma" (PC, PS5, Xbox).
- Al modificar el precio para hacer una rebaja y pulsar "Guardar", el cambio debe verse reflejado inmediatamente en la página principal (tienda) de los usuarios, mostrando el nuevo precio rebajado.

#### R.F.04.4 Borrado de productos
Como administrador del sistema

quiero poder eliminar productos que ya no ofrezcamos

para evitar confusiones en los usuarios.

**Prueba de aceptación**
- Botón de "Dar de baja producto" en la ficha del administrador. Al pulsarlo, pide confirmación. 
- Tras confirmar, el juego ya no debe aparecer en la barra de búsqueda ni en el catálogo de los clientes.

#### R.F.05.1 Listado de suscripciones
Como cliente

quiero acceder a mi listado de suscripciones activas y disponibles

para satisfacer mis necesidades.
 
**Prueba de aceptación**
- En el panel del Cliente habrá una sección "Mi Suscripción". Al entrar, debe mostrar una tarjeta con el estado actual ("Activa"/"Inactiva", según la fecha actual esté entre la fecha de inicio y la fecha de fin) y la fecha de fin, que es la próxima renovación salvo que la suscripción haya sido cancelada. 
- Si no está suscrito, se le mostrará una pantalla de ventas detallando los beneficios de ser suscriptor.

#### R.F.05.2 Creación de suscripciones
Como cliente

quiero poder suscribirme a la plataforma

para aprovechar sus ventajas.

**Prueba de aceptación**
- En la pantalla de beneficios, habrá un botón grande y llamativo que diga "Suscribirse ahora por 50€/año".
- Al pulsarlo, llevará a una pasarela de pago seguro. Una vez completado se le desbloquearán los descuentos disponibles de forma automática en la tienda.

#### R.F.05.3 Edición de suscripciones
Como cliente

quiero poder modificar mi plan de suscripción

para satisfacer mis necesidades.

**Prueba de aceptación**
- Dentro de "Mi Suscripción", debe existir un botón de "Gestionar Método de Pago". Al pulsarlo, debe permitir cambiar el método de pago. Este se gestiona en la pasarela de pago externa. 
- Al guardar el nuevo método de pago, el sistema debe confirmar que los próximos cobros anuales se realizarán en ese nuevo método. 

#### R.F.05.4 Borrado de suscripciones
Como cliente

quiero poder cancelar mi plan de suscripción en cualquier momento

para dejar de tener acceso a los servicios que ofrece una vez ya no los considere necesarios.

**Prueba de aceptación**
- En la parte inferior de la pantalla "Mi Suscripción", debe haber un botón sutil que diga "Cancelar mi suscripción". Al pulsarlo, debe salir una pantalla intentando retener al usuario mostrando lo que se va a perder. 
- Si el usuario pulsa en "Sí, cancelar de todas formas", la suscripción dejará de renovarse y su fecha de fin pasará a ser el final del periodo anual ya pagado. La pantalla debe indicarle claramente que podrá seguir disfrutando de sus beneficios hasta esa fecha.

#### 4.1.1. Requisitos de información

##### R.I.01. Información de usuario
Como administrador del sistema

quiero la siguiente información sobre usuarios:

Email, contraseña y fecha de alta. Además, un usuario cliente tiene nombre y edad, y un usuario administrador del sistema tiene nombre.

Todo usuario es un cliente o un administrador del sistema.
Un usuario cliente está asociado a varios pedidos.
Un usuario cliente puede estar asociado a una suscripción.

**Prueba de aceptación**
- Al consultar un usuario, el sistema muestra su email. La contraseña nunca se muestra.
- El email es obligatorio, tiene un formato válido y no se repite entre usuarios.
- La contraseña es obligatoria y se almacena cifrada, nunca en texto plano.
- Un usuario es un cliente o un administrador del sistema, nunca ambos a la vez.
- Un usuario cliente puede tener varios pedidos asociados.
- Un usuario cliente puede tener como máximo una suscripción asociada.
- Un usuario administrador no tiene pedidos ni suscripción asociados. 

##### R.I.02. Información de devoluciones
Como administrador del sistema
		
quiero la siguiente información sobre devoluciones:

Motivo, fecha de solicitud, estado.

Una devolución está asociada a un pedido.

**Prueba de aceptación**
- Al consultar una devolución, el sistema muestra motivo, fecha de solicitud y estado.
- Toda devolución está asociada a un único pedido; no puede existir una devolución sin pedido.
- Un pedido tiene como máximo una devolución asociada.
- El estado de la devolución es coherente con la fecha de compra del pedido: queda rechazada si han pasado más de 7 días. Se aplica la regla de negocio R.N.03.

##### R.I.03. Información de pedidos
Como cliente

quiero la siguiente información sobre pedidos:

Importe total y fecha de compra.

Cada producto del pedido se registra en una línea de pedido, con su precio unitario.

**Prueba de aceptación**
- Al consultar un pedido, el sistema muestra importe total y la fecha.
- El importe total es siempre mayor que 0. Se aplica la regla de negocio R.N.02.
- Un pedido puede incluir varios productos, y un mismo producto puede aparecer en varios pedidos.
- Cada pedido pertenece a un único cliente.
- El importe total coincide con la suma de los precios unitarios de sus líneas de pedido.

##### R.I.04. Información de productos
Como cliente

quiero la siguiente información sobre productos:

Precio unitario, PEGI, tipo, género, nombre, plataforma.

**Prueba de aceptación**
- Al consultar un producto, el sistema muestra precio, PEGI, tipo, género, nombre y plataforma.
- El precio es un valor numérico mayor que 0 expresado en euros.
- El PEGI es uno de los valores admitidos (0, 3, 7, 12, 16 o 18) y se usa para aplicar la restricción de edad. Se aplica la regla de negocio R.N.01.
- El tipo de producto es "videojuego" o "DLC".

##### R.I.05. Información de suscripciones
Como cliente

quiero la siguiente información sobre suscripciones:

Precio, fecha de inicio, fecha de fin.

**Prueba de aceptación**
- Al consultar una suscripción, el sistema muestra precio, fecha de inicio y fecha de fin.
- El precio de la suscripción es de 50€ al año.
- La fecha de fin no es anterior a la fecha de inicio.
- Una suscripción pertenece a un único usuario.

#### 4.1.2. Reglas de negocio
##### R.N.01. Restricción de edad
Los juegos PEGI 18 no podrán ser vendidos a menores de edad.

##### R.N.02. Restricción de importe
El importe de un pedido no puede ser menor o igual a 0.

##### R.N.03. Restricción de devolución
No se puede devolver un pedido tras 7 días de su compra.

##### R.N.04. Restricción de contraseña
La contraseña de un usuario debe tener al menos 8 caracteres.

##### R.N.05. Restricción de suscripción
Si tienes suscripción activa el precio tiene un 20% descuento.

##### R.N.06. Restricción de pedidos
Un cliente no puede realizar mas de 10 pedidos al mes.

##### R.N.07. Restricción de devolución en DLCs
No se pueden devolver productos de tipo DLC.

### 4.2. Mapa de historias de usuario (opcional)

El mapa se organiza en cinco actividades principales. Cada actividad agrupa las acciones que necesita realizar el usuario.

| Actividad | Historias de usuario |
|:--|:--|
| Gestionar usuarios | Listar usuarios, registrar usuarios, modificar datos y eliminar usuarios. |
| Gestionar productos | Consultar el catalogo, publicar juegos, modificar sus datos y dar de baja productos. |
| Comprar videojuegos | Consultar productos, añadir productos al pedido, comprobar la edad, pagar y consultar pedidos. |
| Gestionar devoluciones | Solicitar una devolucion, consultar su estado, aprobarla o rechazarla y borrar las rechazadas. |
| Gestionar suscripciones | Consultar la suscripcion, contratarla, cambiar el metodo de pago y cancelar la renovacion. |

### 4.3. Requisitos no funcionales (opcional)
#### R.NF.1.1 Rendimiento de la lista de usuarios
Como administrador del sistema

quiero que los usuarios nuevos aparezcan automáticamente en el listado

para tener actualizados los datos y los usuarios.

**Prueba de aceptación:**
- Desde que un usuario completa su registro, este aparece en el listado de usuarios del administrador en menos de 500 ms, sin necesidad de recargar la página.

#### R.NF.2.1 Automatización del estado de las devoluciones
Como administrador del sistema

quiero que el estado de las devoluciones se determine automáticamente

para saber qué devoluciones se han aceptado o rechazado durante el periodo.

**Prueba de aceptación:**
- Al registrarse una devolución, el sistema comprueba automáticamente la fecha de compra del pedido.
- Si han pasado más de 7 días desde la compra, la devolución se rechaza automáticamente. Se aplica la regla de negocio R.N.03.
- Si no han pasado más de 7 días, la devolución queda en estado “Pendiente” hasta su revisión manual y aparece en el listado del administrador.

#### R.NF.3.1 Rapidez y seguridad del pago
Como cliente

quiero que el pago sea rápido y sin errores

para no sufrir cobros duplicados ni problemas con mi cuenta bancaria.

**Prueba de aceptación:**
- El sistema envía la solicitud de pago a la pasarela (por ejemplo, Redsys) en menos de 100 ms desde que el cliente confirma la compra.
- Una vez que la pasarela confirma el pago, el sistema registra la confirmación en menos de 200 ms.
- Si el cliente pulsa varias veces el botón de pago, solo se realiza un cobro.

#### R.NF.4.1 Unicidad de los pedidos simultáneos
Como administrador del sistema
quiero que cada pedido se registre de forma rápida y única
para evitar pedidos o claves digitales duplicados por solapamiento de pedidos.

**Prueba de aceptación:**
- Tras confirmarse el pago, el sistema registra el pedido en menos de 100 ms.
- Cada pedido recibe un número de referencia único, sin repeticiones aunque se registren pedidos casi a la vez.
- Cada pedido recibe del proveedor una clave digital distinta, que no se entrega a ningún otro pedido.

#### R.NF.5.1 Fiabilidad en la cancelación de suscripciones
Como cliente

quiero que la cancelación de mi suscripción sea fiable

para no pagar de manera involuntaria una suscripción.

**Prueba de aceptación:**
- Una vez que el cliente confirma la cancelación, la fecha de fin de la suscripción queda fijada al final del periodo ya pagado, antes de que se ejecute cualquier cobro posterior.
- Antes de cada cobro automático, el sistema comprueba que la suscripción sigue renovándose y, si fue cancelada, no cobra.
- La nueva fecha de fin se refleja en el listado de suscripciones del cliente.

-- fin entregable 1 --

## 5. Modelo conceptual

### 5.1. Diagramas de clases UML

![Diagrama de Tienda de Videojuegos](images/TiendaVideojuegos.drawio.svg)

### 5.2. Escenarios de prueba

Los siguientes escenarios comprueban las reglas más importantes del sistema. Los diagramas representan objetos de ejemplo y sus relaciones.

#### Escenario 1. Compra de un cliente adulto con suscripción activa

**Situación:** Ana tiene 25 años y una suscripción activa. Compra un videojuego PEGI 18 por 59,99 €. La compra se permite y el precio guardado en la línea del pedido es 47,99 € después de aplicar el 20 % de descuento.

```mermaid
classDiagram
    class u1["u1: Usuario"] {
      id = 1
      email = ana@tienda.com
    }
    class c1["c1: Cliente"] {
      id = 1
      nombre = Ana Garcia
      edad = 25
    }
    class s1["s1: Suscripcion"] {
      precio = 50.00
      activa = true
    }
    class pe1["pe1: Producto"] {
      nombre = Shadow Warrior
      pegi = 18
      precio = 59.99
    }
    class p1["p1: Pedido"] {
      id = 1
    }
    class lp1["lp1: LineaPedido"] {
      cantidad = 1
      precioUnitario = 47.99
    }
    u1 --> c1 : usuarioId
    c1 --> s1 : tiene
    c1 --> p1 : realiza
    p1 --> lp1 : contiene
    lp1 --> pe1 : producto
```

**Resultado esperado:** el pedido se guarda y la línea contiene el precio con el descuento.

#### Escenario 2. Un cliente menor intenta comprar un producto PEGI 18

**Situación:** Marta tiene 16 años. Intenta crear un pedido con el producto `Shadow Warrior`, que tiene PEGI 18. El procedimiento `crear_pedido` intenta guardar el pedido y su primera línea dentro de una transacción.

```mermaid
classDiagram
    class c3["c3: Cliente"] {
      id = 3
      nombre = Marta Ruiz
      edad = 16
    }
    class p4["p4: Pedido"] {
      id = 4
    }
    class lp4["lp4: LineaPedido"] {
      cantidad = 1
    }
    class pe2["pe2: Producto"] {
      nombre = Puzzle Kids
      pegi = 3
    }
    class pe1["pe1: Producto"] {
      nombre = Shadow Warrior
      pegi = 18
    }
    c3 --> p4 : realiza
    p4 --> lp4 : ya contiene
    lp4 --> pe2 : producto permitido
    p4 ..> pe1 : intenta anadir
```

**Resultado esperado:** el `TRIGGER` de `LineaPedido` lanza un error y la transacción deshace también la creación del pedido. No queda guardado un pedido sin líneas.

#### Escenario 3. Solicitud de devolución dentro de los siete días

**Situación:** Ana solicita la devolución de un pedido realizado hace dos días. El pedido no contiene productos de tipo DLC.

```mermaid
classDiagram
    class c1["c1: Cliente"] {
      nombre = Ana Garcia
    }
    class p1["p1: Pedido"] {
      fechaCompra = hace 2 dias
    }
    class d1["d1: Devolucion"] {
      motivo = El juego no funciona
      estado = Pendiente
    }
    c1 --> p1 : realiza
    p1 --> d1 : tiene
```

**Resultado esperado:** la devolución se registra con estado `Pendiente`. El administrador podrá aprobarla o rechazarla.

#### Escenario 4. Solicitud de devolución después de siete días

**Situación:** Ana solicita la devolución de un pedido realizado hace quince días. El pedido no contiene DLC.

```mermaid
classDiagram
    class p2["p2: Pedido"] {
      fechaCompra = hace 15 dias
    }
    class d2["d2: Devolucion"] {
      fechaSolicitud = hoy
      estado = Rechazada
    }
    p2 --> d2 : tiene
```

**Resultado esperado:** el `TRIGGER` registra la devolución como `Rechazada` y establece la fecha de confirmación automáticamente.

#### Escenario 5. Solicitud de devolución de un pedido con DLC

**Situación:** un cliente intenta devolver un pedido que contiene un producto cuyo tipo es `DLC`.

**Resultado esperado:** el `TRIGGER` impide crear la devolución y muestra un mensaje indicando que no se pueden devolver pedidos que contengan DLC.

#### Escenario 6. Límite mensual de pedidos

**Situación:** un cliente intenta crear un pedido cuando ya ha realizado diez pedidos durante el mismo mes.

**Resultado esperado:** el `TRIGGER` `limitar_pedidos_mes` impide crear el siguiente pedido.

## 6. Matrices de trazabilidad

| Requisito | Usuario | Cliente | Admin. | Pedido | Producto | Devolución | Suscripción | TipoProducto | TipoPEGI | Gen. Usuario | Compra | Contiene | Pedido–Devol. | Cliente–Susc. | R.N.01 | R.N.02 | R.N.03 | R.N.04 | R.N.05 | R.N.06 | R.N.07 |
|:----------|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|
| R.F.01.1 | X |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |
| R.F.01.2 | X | X | X |   |   |   |   |   |   |   |   |   |   |   |   |   |   | X |   |   |   |
| R.F.01.3 | X |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |
| R.F.01.4 | X |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |
| R.F.02.1 |   | X |   | X |   | X |   |   |   |   | X |   | X |   |   |   |   |   |   |   |   |
| R.F.02.2 |   | X |   | X | X | X |   | X |   |   | X | X | X |   |   |   | X |   |   |   | X |
| R.F.02.3 |   | X |   | X |   | X |   |   |   |   | X |   | X |   |   |   |   |   |   |   |   |
| R.F.02.4 |   |   |   |   |   | X |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |
| R.F.03.1 |   | X |   | X | X |   |   |   |   |   | X | X |   |   |   |   |   |   |   |   |   |
| R.F.03.2 |   | X |   | X | X |   | X |   | X |   | X | X |   | X | X | X |   |   | X | X |   |
| R.F.03.3 |   | X |   | X |   |   |   |   |   |   | X |   |   |   |   |   |   |   |   |   |   |
| R.F.04.1 |   |   |   |   | X |   |   | X | X |   |   |   |   |   |   |   |   |   |   |   |   |
| R.F.04.2 |   |   |   |   | X |   |   | X | X |   |   |   |   |   |   |   |   |   |   |   |   |
| R.F.04.3 |   |   |   |   | X |   |   | X |   |   |   |   |   |   |   |   |   |   |   |   |   |
| R.F.04.4 |   |   |   |   | X |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |
| R.F.05.1 |   | X |   |   |   |   | X |   |   |   |   |   |   | X |   |   |   |   |   |   |   |
| R.F.05.2 |   | X |   |   |   |   | X |   |   |   |   |   |   | X |   |   |   |   | X |   |   |
| R.F.05.3 |   | X |   |   |   |   | X |   |   |   |   |   |   | X |   |   |   |   |   |   |   |
| R.F.05.4 |   | X |   |   |   |   | X |   |   |   |   |   |   | X |   |   |   |   | X |   |   |
| R.I.01 | X | X | X | X |   |   | X |   |   | X | X |   |   | X |   |   |   | X |   |   |   |
| R.I.02 |   |   |   | X |   | X |   |   |   |   |   |   | X |   |   |   | X |   |   |   |   |
| R.I.03 |   | X |   | X | X |   |   |   |   |   | X | X |   |   |   | X |   |   |   |   |   |
| R.I.04 |   |   |   |   | X |   |   | X | X |   |   |   |   |   | X |   |   |   |   |   |   |
| R.I.05 |   | X |   |   |   |   | X |   |   |   |   |   |   | X |   |   |   |   |   |   |   |
| R.N.01 |   | X |   | X | X |   |   |   | X |   | X | X |   |   | X |   |   |   |   |   |   |
| R.N.02 |   |   |   | X |   |   |   |   |   |   |   |   |   |   |   | X |   |   |   |   |   |
| R.N.03 |   |   |   | X |   | X |   |   |   |   |   |   | X |   |   |   | X |   |   |   |   |
| R.N.04 | X |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | X |   |   |   |
| R.N.05 |   | X |   | X | X |   | X |   |   |   |   |   |   | X |   |   |   |   | X |   |   |
| R.N.06 |   | X |   | X |   |   |   |   |   |   | X |   |   |   |   |   |   |   |   | X |   |
| R.N.07 |   |   |   | X | X | X |   | X |   |   |   | X | X |   |   |   |   |   |   |   | X |

-- fin entregable 2 --


## 7. Modelo relacional en 3FN

Se han obtenido las siguientes relaciones al transformar el modelo conceptual. Se utiliza la misma notación de los laboratorios: `!` indica clave primaria, `@` indica clave ajena y `#` indica clave única.

```text
Usuario(!id, #email, contrasena, fechaAlta)
Cliente(!id, @usuarioId, nombre, edad)
Administrador(!id, @usuarioId, nombre)
Producto(!id, precioUnitario, pegi, tipoProducto, genero, nombre, plataforma, activo)
Pedido(!id, @clienteId, fechaCompra)
LineaPedido(!id, #(@pedidoId, @productoId), precioUnitario, cantidad)
Suscripcion(!id, @clienteId, precio, fechaInicio, fechaFin, cancelada)
Devolucion(!id, @pedidoId, motivo, fechaSolicitud, fechaConfirmacion, estado)
```

**Claves y restricciones principales:**

- `Usuario.id`, `Cliente.id`, `Administrador.id`, `Producto.id`, `Pedido.id`, `LineaPedido.id`, `Suscripcion.id` y `Devolucion.id` son claves primarias.
- `Usuario.email` es único.
- `Cliente.usuarioId` y `Administrador.usuarioId` son claves ajenas y únicas. Un usuario no puede aparecer dos veces en el mismo subtipo.
- `Pedido.clienteId` referencia al cliente que realizó el pedido.
- `LineaPedido.pedidoId` y `LineaPedido.productoId` son claves ajenas. La pareja es única, por lo que un producto no se repite en dos líneas del mismo pedido.
- `Suscripcion.clienteId` es una clave ajena y única: un cliente puede tener como máximo una suscripción.
- `Devolucion.pedidoId` es una clave ajena y única: un pedido puede tener como máximo una devolución.

El importe de un pedido no se guarda en `Pedido`, ya que se obtiene sumando `precioUnitario * cantidad` de sus líneas. Así no se almacena dos veces el mismo dato y se evita que el importe guardado quede desactualizado.

Los valores permitidos de `pegi` y `tipoProducto` se controlan mediante `CHECK`. De esta forma no hace falta crear tablas para los dos enumerados del diagrama.

### 7.1. Justificación de la estrategia de transformación de jerarquías

En el modelo conceptual existe una jerarquía entre `Usuario`, `Cliente` y `Administrador del sistema`. La jerarquía es **completa y disjunta**: todo usuario debe ser cliente o administrador, y nunca puede ser ambos a la vez.

Se ha elegido la estrategia de crear una tabla para la clase general (`Usuario`) y una tabla para cada subtipo (`Cliente` y `Administrador`). Es la misma estrategia que aparece en el Laboratorio 2 para transformar la generalización de `Usuario`, `Cliente` y `Empleado`.

Los datos comunes (`email`, `contrasena` y `fechaAlta`) se guardan en `Usuario`. Los datos propios de cada subtipo se guardan en su tabla. `usuarioId` relaciona cada subtipo con `Usuario` y tiene una restricción `UNIQUE`.

La disyunción se comprueba con dos `TRIGGER`: uno impide insertar como cliente un usuario que ya sea administrador y el otro impide insertar como administrador un usuario que ya sea cliente. Los procedimientos `registrar_cliente` y `registrar_administrador` crean el usuario y su subtipo en una misma operación.

La participación completa se debe respetar utilizando esos procedimientos para registrar usuarios. Una inserción manual directa en `Usuario` podría dejar temporalmente un usuario sin subtipo; por eso, para dar de alta usuarios se deben utilizar los procedimientos indicados.

La longitud mínima de la contraseña sí se comprueba con `CHAR_LENGTH`, igual que en el Laboratorio 2. El cifrado de la contraseña no se realiza en estos scripts porque no se ha trabajado en los laboratorios adjuntos; en una aplicación real la contraseña debe cifrarse antes de enviarla a la base de datos.


### 8. Matriz de trazabilidad MC/SQL

La siguiente matriz relaciona las tablas, restricciones y `TRIGGER` de SQL con las entidades y reglas de negocio del modelo conceptual.

| Elemento SQL | Usuario | Cliente | Administrador | Producto | Pedido | LineaPedido | Suscripcion | Devolucion | R.N.01 | R.N.02 | R.N.03 | R.N.04 | R.N.05 | R.N.06 | R.N.07 |
|:--|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|
| TABLA Usuario | X | | | | | | | | | | | X | | | |
| TABLA Cliente | X | X | | | | | | | X | | | | | | |
| TABLA Administrador | X | | X | | | | | | | | | | | | |
| TABLA Producto | | | | X | | | | | X | X | | | | | X |
| TABLA Pedido | | X | | | X | | | | | X | X | | | X | |
| TABLA LineaPedido | | | | X | X | X | | | X | X | | | X | | X |
| TABLA Suscripcion | | X | | | | | X | | | | | | X | | |
| TABLA Devolucion | | | | | X | | | X | | | X | | | | X |
| TRIG comprobar_cliente_no_administrador | X | X | X | | | | | | | | | | | | |
| TRIG comprobar_administrador_no_cliente | X | X | X | | | | | | | | | | | | |
| TRIG limitar_pedidos_mes y limitar_pedidos_mes_update | | X | | | X | | | | | | | | | X | |
| TRIG comprobar_linea_pedido | | X | | X | X | X | X | | X | X | | | X | | |
| TRIG evitar_pedido_sin_lineas | | | | | X | X | | | | X | | | | | |
| TRIG comprobar_devolucion | | | | X | X | X | | X | | | X | | | | X |
| TRIG actualizar_devolucion | | | | | X | | | X | | | X | | | | |
| PROC registrar_cliente / registrar_administrador | X | X | X | | | | | | | | | X | | | |
| PROC crear_pedido / borrar_pedido | | X | | X | X | X | | | X | X | | | X | X | |
| PROC solicitar_devolucion / gestionar_devolucion / borrar_devolucion_rechazada | | | | X | X | X | | X | | | X | | | | X |
| PROC crear_suscripcion / cancelar_suscripcion | | X | | | | | X | | | | | | X | | |
| PROC dar_de_baja_producto | | | | X | | | | | | | | | | | |
| CHECK email y contraseña | X | | | | | | | | | | | X | | | |
| CHECK precio, PEGI y tipo de producto | | | | X | | | | | X | X | | | | | X |
| CHECK cantidad y precio de línea | | | | | | X | | | | X | | | | | |
| CHECK fechas y precio de suscripción | | X | | | | | X | | | | | | X | | |

-- fin entregable 3 --

## Referencias




