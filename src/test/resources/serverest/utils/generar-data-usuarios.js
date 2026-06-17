function fn() {

    let uuid = java.util.UUID.randomUUID()
        .toString()
        .replaceAll("-", "0")
        .substring(0, 16);

    return {
        obtenerId: function() {
            return uuid;
        },

        obtenerNombre: function() {
            return 'usuario ' + uuid;
        },

        obtenerEmail: function() {
            return 'usuariotemporal' + uuid + '@inetum.com';
        },

        obtenerContrasenia: function() {
            return 'contrasenia' + uuid;
        }
    };
}