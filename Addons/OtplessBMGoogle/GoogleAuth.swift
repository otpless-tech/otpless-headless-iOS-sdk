//
//  GoogleAuth.swift
//  OtplessBM
//
//  Created by Hast Sinha on 13/12/26.
//
//  Google add-on: real Google sign-in for OtplessBM. The core finds this class by its
//  Objective-C name `OtplessBMGoogleAuth` (see OtplessAddons.swift in the core).
//

import UIKit
@_spi(OtplessAddon) import OtplessBM
@preconcurrency import GoogleSignIn

@objc(OtplessBMGoogleAuth)
final class GoogleAuth: NSObject, GoogleAuthProtocol {
    
    func isGIDDeeplink(url: URL) -> Bool {
        return GIDSignIn.sharedInstance.handle(url)
    }
    
    @MainActor
    func signIn(
        vc: UIViewController,
        withHint hint: String?,
        shouldAddAdditionalScopes additionalScopes: [String]?,
        withNonce nonce: String?
    ) async -> GoogleSignInResponse {
        do {
            let signInResult = try await GIDSignIn.sharedInstance.signIn(
                withPresenting: vc,
                hint: hint,
                additionalScopes: additionalScopes,
                nonce: nonce
            )
            
            guard let idToken = signInResult.user.idToken?.tokenString else {
                return handleSignInError("Invalid idToken")
            }
            
            return GoogleSignInResponse(
                success: true,
                idToken: idToken,
                error: nil
            )
        } catch {
            return handleSignInError(error.localizedDescription)
        }
    }
    
    private func handleSignInError(_ errorDescription: String) -> GoogleSignInResponse {
        return GoogleSignInResponse(
            success: false,
            idToken: nil,
            error: errorDescription
        )
    }
}
