<?php

namespace App\Http\Controllers;
use App\Http\Requests\LoginRequest;
use App\Http\Requests\RegisterRequest;
use App\Http\Requests\ForgotPasswordRequest;
use App\Models\User;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Password;
use Illuminate\Support\Facades\Auth;
use App\Helpers\AppHelper;
use App\Http\Requests\ResetPasswordRequest;

class AuthController extends Controller
{

    public function __construct()
    {

    }
    /**
     * Handle user registration.
     *
     * @param RegisterRequest $request
     * @return \Illuminate\Http\JsonResponse
     */
    public function register(RegisterRequest $request)
    {
        return $this->handleWithTryCatch(function () use ($request) {
            
            $data = $request->validated();
            $user = User::create([
                'id' => AppHelper::generateUuid(), // Assuming you have a method to generate UUIDs
                'first_name' => $data['first_name'] ?? null,
                'last_name' => $data['last_name'] ?? null,
                'email' => $data['email'],
                'password' =>  Hash::make($data['password']),
                'phone_number' => $data['phone_number'] ?? null,
                'role_id' => $data['role_id'] ?? null,
                'year' => AppHelper::getCurrentYear(1) // Assuming year is auto-generated
            ]);
            $token = $user->createToken('auth_token')->plainTextToken;
            return $this->sendResponse([
                'user' => $user,
                'token' => $token
            ], 'Registration successful');
        }, 'Registration failed');
    }
    /**
     * Handle user login.
     *
     * @param LoginRequest $request
     * @return \Illuminate\Http\JsonResponse
     */
    public function login(LoginRequest $request)
    {
        return $this->handleWithTryCatch(function () use ($request) {
            $data = $request->validated();
            $user = User::where('email', $data['email'])->first();
            if (!$user || !Hash::check($data['password'], $user->password)) {
                return $this->sendError('Login Failed.', ['error' => 'The email or password you entered is invalid, Please try again!']);
            }
            $token = $user->createToken('auth_token')->plainTextToken;
            return $this->sendResponse([
                'user' => $user,
                'token' => $token
            ], 'You have successfully logged in.');
        }, 'Login failed');
    }
    /**
     * Handle forgot password request.
     *
     * @param ForgotPasswordRequest $request
     * @return \Illuminate\Http\JsonResponse
     */
    public function forgotPassword(ForgotPasswordRequest $request)
    {
        return $this->handleWithTryCatch(function () use ($request) {
            $data = $request->validated();
            $status = Password::sendResetLink([
                'email' => $data['email']
            ]);
            if ($status === Password::RESET_LINK_SENT) {
                return $this->sendResponse([], __($status));
            } else {
                return $this->sendError(__($status), 400);
            }
        }, 'Forgot password failed');
    }
    /**
     * Handle password reset.
     *
     * @param ResetPasswordRequest $request
     * @return \Illuminate\Http\JsonResponse
     */
    public function resetPassword(ResetPasswordRequest $request)
    {
        return $this->handleWithTryCatch(function () use ($request) {
            $data = $request->validated();
              
            $status = Password::reset($data, function ($user, $password) {
                $user->password = Hash::make($password);
                $user->save();      

            });
            if ($status === Password::PASSWORD_RESET) {
                return $this->sendResponse([], __($status));
            } else {
                return $this->sendError(__($status), 400);
            }
        }, 'Reset password failed');
    }

  
}

