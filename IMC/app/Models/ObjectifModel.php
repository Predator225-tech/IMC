<?php

namespace App\Models;

use CodeIgniter\Model;

class ObjectifModel extends Model
{
    protected $table = "objectifs";
    protected $primaryKey = 'id_objectif';
    protected $allowedFields = ['libelle'];

    protected $validationRules = [
        'libelle' => 'required|min_length[3]'
    ];

    public function getAllObjectif()
    {
        return $this->findAll();
    }
    
}