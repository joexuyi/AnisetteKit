//
//  Constants.swift
//  AnisetteKit
//
//  Created by Magesh K on 07/09/26.
//  Copyright © 2026 Magesh K. All rights reserved.
//

import Foundation

public enum AnisetteConstants {
    public static let defaultClientInfo     = "<MacBookPro17,1> <Mac OS X;27.2.1;26B131> <com.apple.AuthKit/1 (com.apple.akd/1.0)>"
    public static let defaultUserAgent      = "akd/1.0 CFNetwork/3896.200.61 Darwin/27.2.0"
    public static let defaultRoutingInfo    = "17106176"    // 0x01050500 default US routing code 
    public static let defaultLocalUserID    = "0000000000000000000000000000000000000000000000000000000000000001"
    public static let defaultSerialNumber   = "C02000000000"
    public static let defaultLocale         = "en_US"
    public static let defaultTimeZone       = "UTC"
    public static let posixLocaleIdentifier = "en_US_POSIX"
    public static let iso8601DateFormat     = "yyyy-MM-dd'T'HH:mm:ss'Z'"

    public enum URLs {
        public static let grandSlamLookup = URL(string: "https://gsa.apple.com/grandslam/GsService2/lookup")!
    }

    // Xcode identity Apple now requires on GrandSlam-facing requests (incl. provisioning).
    public enum Identity {
        public static let clientBundleID = "com.apple.dt.Xcode"
        public static let clientAppName  = "Xcode"
        public static let appInfo        = "com.apple.gs.xcode.auth"
        public static let xcodeVersion   = "27.0 (27A5218g)"
    }

    /// Serial used whenever a request would otherwise carry "0" or no serial.
    public static func normalizedSerial(_ serial: String?) -> String {
        guard let serial, !serial.isEmpty, serial != "0" else { return defaultSerialNumber }
        return serial
    }

    /// "<macOS;" is answered with HTTP 503; "<Mac OS X;" is the accepted spelling.
    public static func normalizedClientInfo(_ clientInfo: String) -> String {
        clientInfo.replacingOccurrences(of: "<macOS;", with: "<Mac OS X;")
    }

    public enum Headers {
        public static let contentTypePlist = "text/x-xml-plist"
        public static let acceptAll        = "*/*"
        public static let contentType      = "Content-Type"
        public static let accept           = "Accept"
        public static let userAgent        = "User-Agent"
        public static let clientInfo       = "X-Mme-Client-Info"
        public static let deviceID         = "X-Mme-Device-Id"
        public static let localUserID      = "X-Apple-I-MD-LU"
        public static let routingInfo      = "X-Apple-I-MD-RINFO"
        public static let oneTimePassword  = "X-Apple-I-MD"
        public static let machineID        = "X-Apple-I-MD-M"
        public static let serialNumber     = "X-Apple-I-SRL-NO"
        public static let clientTime       = "X-Apple-I-Client-Time"
        public static let locale           = "X-Apple-Locale"
        public static let timeZone         = "X-Apple-I-TimeZone"
    }

    public enum Files {
        public static let adiPb = "adi.pb"
        public static let rinfo = "rinfo"
    }

    public enum Libraries {
        public static let requiredNames = [
            "libstoreservicescore.so",
            "libCoreADI.so"
        ]
    }
}