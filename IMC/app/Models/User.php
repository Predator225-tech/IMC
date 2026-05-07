<?php
namespace App\Models;
use CodeIgniter\Model;

class User extends Model
{

    protected $table = "users";
    protected $primaryKey = 'id';
    protected $allowedFields = ['nom', 'email', 'genre', 'mdp'];
    protected $validationRules = [
        'nom'   => 'required|min_length[3]',
        'email' => 'required|valid_email|is_unique[users.email]',
        'genre' => 'required|in_list[M,F]',
        'mdp'   => 'required|min_length[6]'
    ];
    public function insertUser($data)
    {
        return $this->insert($data);
    }
}
