
permissions = [
  # Dashboard
  { name: "home.index", description: "Consultar panel principal" },

  # Points
  { name: "points.index", description: "Consultar puntos" },
  { name: "points.show", description: "Ver detalle de puntos" },
  { name: "points.create", description: "Crear puntos" },
  { name: "points.update", description: "Editar puntos" },
  { name: "points.destroy", description: "Eliminar puntos" },

  # Zones
  { name: "zones.index", description: "Consultar zonas" },
  { name: "zones.show", description: "Ver detalle de zonas" },
  { name: "zones.create", description: "Crear zonas" },
  { name: "zones.update", description: "Editar zonas" },
  { name: "zones.destroy", description: "Eliminar zonas" },

  # Centers
  { name: "centers.index", description: "Consultar centros de costo" },
  { name: "centers.show", description: "Ver detalle de centros de costo" },
  { name: "centers.create", description: "Crear centros de costo" },
  { name: "centers.update", description: "Editar centros de costo" },
  { name: "centers.destroy", description: "Eliminar centros de costo" },

  # Technologies
  { name: "technologies.index", description: "Consultar tecnologías" },
  { name: "technologies.show", description: "Ver detalle de tecnologías" },
  { name: "technologies.create", description: "Crear tecnologías" },
  { name: "technologies.update", description: "Editar tecnologías" },
  { name: "technologies.destroy", description: "Eliminar tecnologías" },

  # Users
  { name: "users.index", description: "Consultar usuarios" },
  { name: "users.show", description: "Ver detalle de usuarios" },
  { name: "users.create", description: "Crear usuarios" },
  { name: "users.update", description: "Editar usuarios" },
  { name: "users.destroy", description: "Eliminar usuarios" },

  # Roles
  { name: "roles.index", description: "Consultar roles" },
  { name: "roles.show", description: "Ver detalle de roles" },
  { name: "roles.create", description: "Crear roles" },
  { name: "roles.update", description: "Editar roles" },
  { name: "roles.destroy", description: "Eliminar roles" }
]

# Create permissions
permissions.each do |attributes|
  Permission.find_or_create_by!(name: attributes[:name]) do |permission|
    permission.description = attributes[:description]
  end
end

# Default role permissions
admin_role = Role.find_by!(description: "Administrador")
supervisor_role = Role.find_by!(description: "supervisor")

Permission.find_each do |permission|
  RolePermission.find_or_create_by!(
    role: admin_role,
    permission: permission
  )
end

supervisor_permissions = %w[
  points.index
  points.show
  points.create
  points.update
  zones.index
  zones.show
  centers.index
  centers.show
  technologies.index
  technologies.show
]

supervisor_permissions.each do |permission_name|
  permission = Permission.find_by!(name: permission_name)

  RolePermission.find_or_create_by!(
    role: supervisor_role,
    permission: permission
  )
end
