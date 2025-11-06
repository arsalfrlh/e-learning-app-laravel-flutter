<?php

namespace App\Http\Controllers;

use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Validator;

class UserApiController extends Controller
{
    public function update(Request $request){
        $user = $request->user();
        if($user->email == $request->email){
            $validator = Validator::make($request->all(),[
                'name' => 'required',
                'email' => 'required|email',
                'profile' => 'nullable|image|mimes:jpeg,jpg,png',
                'bio' => 'nullable'
            ]);
        }else{
            $validator = Validator::make($request->all(),[
                'name' => 'required',
                'email' => 'required|email|unique:users',
                'profile' => 'nullable|image|mimes:jpeg,jpg,png',
                'bio' => 'nullable'
            ]);
        }

        if($validator->fails()){
            return response()->json(['message' => $validator->errors()->all(), 'success' => false]);
        }

        if($request->hasFile('profile')){
            if(isset($user->profile) && file_exists(public_path('images/'.$user->profile))){
                unlink(public_path('images/'.$user->profile));
            }

            $profile = $request->file('profile');
            $nmprofile = time() . '_' . $profile->getClientOriginalName();
            $profile->move(public_path('images'), $nmprofile);
        }else{
            $nmprofile = $user->profile;
        }
        
        User::where('id', $user->id)->update([
            'name' => $request->name,
            'email' => $request->email,
            'profile' => $nmprofile,
            'bio' => $request->bio,
        ]);

        return response()->json(['message' => "Mengupdate Profile Berhasil", 'success' => true]);
    }

    public function adminIndex(Request $request){
        $user = $request->user();
        $data = [
            "admin" => User::where('id','!=',$user->id)->where('role','admin')->get(),
            'instruktor' => User::withCount("course")->where('role','instructor')->get(),
            'student' => User::where('role','student')->get(),
        ];
        return response()->json(['message' => "Menampilkan semua data User", 'success' => true, 'data' => $data]);
    }
}
