function fn() {

    var obtenerNumeroRandom = function() {
        return Math.floor(Math.random() * 10000);
    };

    return {
        obtenerNombre: function() {
            var random = obtenerNumeroRandom();
            return 'usuario ' + random;
        },

        obtenerEmail: function() {
            var random = obtenerNumeroRandom();
            return 'usuariotemporal' + random + '@inetum.com';
        },

        obtenerContrasenia: function() {
            var random = obtenerNumeroRandom();
            return 'contrasenia' + random;
        }
    };
}