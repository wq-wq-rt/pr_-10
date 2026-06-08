yc_token  = "t1.9euelZqRxpqZmpfLl5zNzceayImajO3rnpWamsmdlpecls6Vi5aKys-Misnl8_clXXou-e9MbHMo_d3z92ULeC7570xscyj9zef1656VmpOXmsrJmM_Ik47MnZKdkseO7_zN5_XrnpWanJ7Ol5aOyZmRyZaVlJeczMvv_cXrnpWak5eaysmYz8iTjsydkp2Sx44.vSRxosHJAp_QvE10nBK8u_759ib4FFHhGb3ZISaTux38B-PrhlTaFahgRmRn_wY_b_JMaE_Nz9S2WF8FK0p9Cg"
cloud_id  = "b1g0809ebq4j8fp29vhn"
folder_id = "b1g7qtkd83p8es7k2h41"

virtual_machines = {
    "vm-1" = {
      vm_name      = "vm_1" # Имя ВМ
      vm_desc      = "Описание для инженеров. Его видно только здесь" # Описание
      vm_cpu       = 2 # Кол-во ядер процессора
      ram          = 2 # Оперативная память в ГБ
      disk         = 20 # Объём диска в ГБ
      disk_name    = "ubuntu-24-disk-1" # Название диска
      template     = "fd8qh3qqmbq35jn5920n" # ID образа ОС для использования
    },
    "vm-2" = {
      vm_name      = "vm_2" # Имя ВМ
      vm_desc      = "Описание для инженеров. Его видно только здесь"
      vm_cpu       = 2 # Кол-во ядер процессора
      ram          = 2 # Оперативная память в ГБ
      disk         = 20 # Объём диска в ГБ
      disk_name    = "ubuntu-24-disk-2" # Название диска
      template     = "fd8qh3qqmbq35jn5920n" # ID образа ОС для использования
    }
    "vm-3" = {
      vm_name      = "vm_3" # Имя ВМ
      vm_desc      = "Описание для инженеров. Его видно только здесь"
      vm_cpu       = 2 # Кол-во ядер процессора
      ram          = 2 # Оперативная память в ГБ
      disk         = 20 # Объём диска в ГБ
      disk_name    = "ubuntu-24-disk-3" # Название диска
      template     = "fd8qh3qqmbq35jn5920n" # ID образа ОС для использования
    }





} 
