<?php

namespace App\Http\Controllers;

use App\Models\ChatRoom;
use App\Models\Message;
use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Validator;

class MessageApiController extends Controller
{
    public function index(Request $request){
        $user = $request->user();
        $data = User::where('id','!=',$user->id)->where(function($query) use ($user){
            //di model user punyaorm sender |masuk ke model ChatRoom dgn orm sender di simpan di $senderQuery
            $query->whereHas('sender', function($senderQuery) use ($user){
                // Cari user lain yang pernah mengirim pesan kepada saya (receiver_id = saya).
                //bukan whereHas('sender' $senderQuery->where('sender_id' karena itu akan mencari data saya sendiri jadi data user tidak akan ditampilkan karena !=
                $senderQuery->where('receiver_id', $user->id);
            })->orWhereHas('receiver', function($receiverQuery) use ($user){
                // Cari user lain yang pernah saya kirim pesan (sender_id = saya).
                $receiverQuery->where('sender_id', $user->id);
            });
        })->get();

        return response()->json(['message' => 'Menampilkan data Chat User', 'success' => true, 'data' => $data]);
    }

    public function chatRoom(Request $request){
        $validator = Validator::make($request->all(),[
            'receiver_id' => 'required|numeric'
        ]);

        if($validator->fails()){
            return response()->json(['message' => $validator->errors()->all(), 'success' => false]);
        }
        
        $user = $request->user();
        $receiver = $request->get('receiver_id');
        $chatRoom = ChatRoom::where('sender_id', $user->id)->where('receiver_id', $receiver)->orWhere('sender_id', $receiver)->where('receiver_id', $user->id)->first();
        if(!$chatRoom){
            $chatRoom = ChatRoom::create([
                'sender_id' => $user->id,
                'receiver_id' => $receiver
            ]);
        }

        $data = Message::with('user')->where('chat_id', $chatRoom->id)->get();
        Message::where('chat_id', $chatRoom->id)->where('id_user','!=',$user->id)->where('status','!=','read')->update([
            'status' => 'read'
        ]);

        return response()->json(['message' => "Menampilkan data Message", 'success' => true, 'data' => $data]);
    }

    public function chatMessage(Request $request){
        $validator = Validator::make($request->all(),[
            'receiver_id' => 'required|numeric',
            'message' => 'required',
            'gambar' => 'nullable|image|mimes:jpg,jpeg,png'
        ]);

        if($validator->fails()){
            return response()->json(['message' => $validator->errors()->all(), 'success' => false]);
        }

        $user = $request->user();
        $receiver = $request->receiver_id;
        $chatRoom = ChatRoom::where('sender_id', $user->id)->where('receiver_id', $receiver)->orWhere('sender_id', $receiver)->where('receiver_id', $user->id)->first();
        if(!$chatRoom){
            $chatRoom = ChatRoom::create([
                'sender_id' => $user->id,
                'receiver_id' => $receiver
            ]);
        }

        if($request->hasFile('gambar')){
            $gambar = $request->file('gambar');
            $nmgambar = time() . '_' . $gambar->getClientOriginalName();
            $gambar->move(public_path('images'),$nmgambar);
        }else{
            $nmgambar = null;
        }

        Message::create([
            'chat_id' => $chatRoom->id,
            'id_user' => $user->id,
            'message' => $request->message,
            'gambar' => $nmgambar,
        ]);

        return response()->json(['message' => "Pesan berhasil dikirim", 'success' => true]);
    }
}
