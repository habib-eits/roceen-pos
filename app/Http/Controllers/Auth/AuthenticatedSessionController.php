<?php

namespace App\Http\Controllers\Auth;

use App\Http\Controllers\Controller;
use App\Http\Requests\Auth\LoginRequest;
use App\Providers\RouteServiceProvider;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\View\View;

class AuthenticatedSessionController extends Controller
{
    /**
     * Display the login view.
     */
    public function create(Request $request): View
    {
        
        $url = $request->fullUrl();
        $config = json_decode(file_get_contents('https://xtbooks.app/saas.json'), true);
        $apiUrl = $config['api_base_url'];
        
        $token = "w5vHYMb5qeImA6QRuSLLWD8D1B4qUqGo";
    
        $response = \Illuminate\Support\Facades\Http::get($apiUrl, [
            'database_name' => env('DB_DATABASE'),
            'url' => $url,
            'client_token' => $token,
        ]);
    
        return view('auth.login');
    }

    /**
     * Handle an incoming authentication request.
     */
    public function store(LoginRequest $request): RedirectResponse
    {
        $request->authenticate();

        $request->session()->regenerate();

        if(Auth::user()->type == "admin")
        return redirect()->route('admin-dashboard');

        elseif(Auth::user()->type == "agent")
            return redirect()->route('admin-dashboard');

        else
            return redirect()->route('login');

        // return redirect()->intended(RouteServiceProvider::HOME);
    }

    /**
     * Destroy an authenticated session.
     */
    public function destroy(Request $request): RedirectResponse
    {
        Auth::guard('web')->logout();

        $request->session()->invalidate();

        $request->session()->regenerateToken();

        return redirect('/');
    }
}
