<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class CourseSection extends Model
{
    protected $table = "course_section";
    protected $fillable = ['course_id','title'];

    function courseLesson(){
        return $this->hasMany(CourseLesson::class,'course_section_id');
    }
}
