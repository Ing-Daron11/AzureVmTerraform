### Qué se hace paso a paso?

1. **az login**  
   Para iniciar sesión en la cuenta de azure

2. **terraform init**  
   Inicializa el directorio de trabajo de Terraform y descarga los proveedores necesarios.  
   ![Inicialización de Terraform](images/image.png)

3. **terraform plan**  
   Muestra el plan de ejecución de Terraform y aquí creamos la contraseña para continuar.  
   ![Solicitud de contraseña](images/image-1.png)  
   ![Plan de Terraform](images/image-2.png)

4. **terraform apply**  
   Se aplican los cambios definidos en el plan y crea los recursos en Azure.  
   ![Aplicación de cambios](images/image-3.png)

5. **ssh azureuser@$(terraform output -raw public_ip)**  
   Nos conectamos a Azure por SSH a la máquina virtual creada usando la IP pública generada por Terraform.  
   ![Conexión SSH exitosa](images/image-5.png)  
   ![Terminal SSH](images/image-4.png)

6. **Verificación en Azure Portal**  
   Si revisamos en el portal de Azure vemos que los recursos crearon correctamente.  
   ![Verificación en Azure](images/image-6.png)