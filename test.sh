#!/bin/bash

# Persiapan direktori dan file project_plans
mkdir -p ~/Documents/project_plans
touch ~/Documents/project_plans/{season1,season2}_project_plan.odf

# Buat file tv_season*.ogg
touch tv_season{1..2}_episode{1..6}.ogg

# Buat file mystery_chapter*.odf
touch mystery_chapter{1..8}.odf

# Buat direktori season1 dan season2 untuk Video
mkdir -p ~/Videos/season{1..2}
mv tv_season1* ~/Videos/season1
mv tv_season2* ~/Videos/season2

# Buat direktori my_bestseller beserta subdir
mkdir -p ~/Documents/my_bestseller/chapters
mkdir ~/Documents/my_bestseller/{editor,changes,vacation}

# Pindahkan chapter ke folder chapters
cd ~/Documents/my_bestseller/chapters
mv ~/mystery_chapter* .

# Pindahkan sebagian chapter ke editor dan vacation
mv mystery_chapter{1..2}.odf ../editor
mv mystery_chapter{7,8}.odf ../vacation

# Copy episode1 ke vacation
cd ~/Videos/season2
cp *episode1.ogg ~/Documents/my_bestseller/vacation

# Copy episode2 ke vacation
cd -
cp *episode2.ogg ~/Documents/my_bestseller/vacation

# Copy chapter 5 dan 6 ke changes
cd ~/Documents/my_bestseller
cp chapters/mystery_chapter[56].odf changes

# Masuk ke changes dan buat salinan dengan timestamp dan tanggal
cd changes
cp mystery_chapter5.odf mystery_chapter5_$(date +%F).odf
cp mystery_chapter5.odf mystery_chapter5_$(date +%s).odf

# Hapus file mystery* di changes
rm mystery*
cd ..

# Hapus direktori changes dan vacation
rmdir changes 2>/dev/null || rm -r changes
rm -r vacation

# Buat direktori backups dan symlink ke project_plan
mkdir -p ~/Documents/backups
ln ~/Documents/project_plans/season2_project_plan.odf \
   ~/Documents/backups/season2_project_plan.odf.back

# Tampilkan isi direktori Documents secara rekursif
ls -lR ~/Documents/
