#!/bin/bash

# Persiapan project plans
mkdir -p ~/Documents/project_plans
touch ~/Documents/project_plans/{season1,season2}_project_plan.odf
ls -lR ~/Documents/

# Membuat file TV series
touch tv_season{1..2}_episode{1..6}.ogg
ls tv*

# Membuat file mystery chapters
touch mystery_chapter{1..8}.odf
ls mys*

# Membuat direktori video dan pindahkan file TV
mkdir -p ~/Videos/season{1..2}
ls ~/Videos
mv tv_season1* ~/Videos/season1
mv tv_season2* ~/Videos/season2
ls -R ~/Videos

# Membuat struktur direktori my_bestseller
mkdir -p ~/Documents/my_bestseller/chapters
ls -R ~/Documents
mkdir ~/Documents/my_bestseller/{editor,changes,vacation}
ls -R ~/Documents

# Pindahkan mystery chapters
cd ~/Documents/my_bestseller/chapters
mv ~/mystery_chapter* .
ls
mv mystery_chapter{1..2}.odf ../editor
ls
mv mystery_chapter{7,8}.odf ../vacation
ls

# Salin episode TV ke vacation
cd ~/Videos/season2
cp *episode1.ogg ~/Documents/my_bestseller/vacation
cd ~/Documents/my_bestseller/vacation
ls
cd -
cp *episode2.ogg ~/Documents/my_bestseller/vacation
cd -
ls

# Salin chapters ke changes
cd ~/Documents/my_bestseller
cp chapters/mystery_chapter[56].odf changes
ls chapters
ls changes

# Buat backup versi timestamp
cd changes
cp mystery_chapter5.odf mystery_chapter5_$(date +%F).odf
cp mystery_chapter5.odf mystery_chapter5_$(date +%s).odf
ls

# Bersihkan dan hapus directory changes & vacation
rm mystery*
cd ..
rm changes
rmdir changes
ls
rm -r vacation
ls

# Kembali ke home
cd

# Membuat backups dan symbolic link
mkdir ~/Documents/backups
ln ~/Documents/project_plans/season2_project_plan.odf \
   ~/Documents/backups/season2_project_plan.odf.back
ls -lR ~/Documents/
