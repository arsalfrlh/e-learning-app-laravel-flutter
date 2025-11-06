<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class CourseLesson extends Model
{
    protected $table = "course_lesson";
    protected $fillable = ['course_section_id','title','content_type','content'];
}
