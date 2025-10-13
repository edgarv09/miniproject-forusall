# Cambio: Incluir Devise helpers en ApplicationController

Fecha: 2025-10-12

Descripción:
Se incluyeron los helpers de Devise en `ApplicationController` añadiendo `include Devise::Controllers::Helpers`.

Motivación:
Algunos controladores (por ejemplo `HomeController`) usan `before_action :authenticate_user!` y métodos como `current_user`. Estos helpers no estaban disponibles globalmente en algunos contextos. Incluirlos en el `ApplicationController` garantiza que `authenticate_user!`, `current_user`, `user_signed_in?`, y otros helpers de Devise estén disponibles en todos los controladores que heredan de `ApplicationController`.

Notas:

- Si la aplicación fuese API-only (heredando de `ActionController::API`), habría que incluir los helpers manualmente; en este proyecto la `ApplicationController` ya hereda de `ActionController::Base`.

- Reinicia el servidor después del deploy para que los cambios tomen efecto.

Pruebas rápidas:

- Iniciar servidor y cargar la ruta raíz (/). El error `undefined method 'authenticate_user!'` deja de aparecer.
