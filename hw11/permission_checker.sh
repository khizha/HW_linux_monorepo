 #!/bin/bash

DIR="/opt/060326-ptm/khizhnyak"

echo
echo "Список прав на файлы внутри директории " $DIR
ls -l "$DIR" | grep "^-" | awk -F ' ' '{print $1}'

for FILE in $DIR/*    
   do
       if [[ -f "$FILE" && "$FILE" == *.sh ]]  
#       if [ -f "$FILE" ]
       then
           chmod +x "$FILE"
       fi
done

