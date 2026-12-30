//
//  ImportExportError.swift
//  LocoKit2
//
//  Created on 2025-05-22
//

import Foundation

public enum ImportExportError: Error {
    
    // MARK: - Export errors
    
    case exportInProgress
    case exportNotInitialised
    case manifestUnreadable          // manifest exists in iCloud but couldn't be materialised/read — skip this run, never first-run
    case manifestMissingButDataPresent  // no readable manifest, but the backup folder has data — abort rather than re-export from scratch

    // MARK: - General import errors
    
    case importInProgress
    case importNotInitialised
    case missingMetadata
    case missingPlacesDirectory
    case missingItemsDirectory
    case missingSamplesDirectory
    case invalidBookmark
    case securityScopeAccessDenied
    
    // MARK: - Legacy LocoKit import errors
    
    case importAlreadyInProgress
    case databaseConnectionFailed
    case missingLocoKitDatabase
    case missingArcAppDatabase

    // MARK: - Old app backup-set import errors (BIG-399)

    case noBackupSetsFound          // the picked folder holds no old-app backup set, at any depth searched
    case insufficientFreeSpace      // the free-space guard refused to start
    case backupFilesNotDownloaded   // iCloud placeholders stood in for files the run needed; retry once downloaded
    case localCopyMissing           // the container copy an import or resume reads is gone (BIG-399 copy-first)
    case invalidDatabaseSchema
    case importCancelled
    case placeImportFailed
    case timelineItemImportFailed
    case sampleImportFailed
    case noteImportFailed
    case validationFailed
    
    // MARK: - iCloud errors

    case iCloudNotAvailable
    case deviceIdentifierUnavailable

    // MARK: - Edge restoration errors
    
    case missingEdgeRecords

    // MARK: - Partial import blocking

    case partialImportInProgress
    case exportIdMismatch
}

// BIG-795: without this, `localizedDescription` is the NSError bridge's "The operation couldn't be
// completed. (LocoKit2.ImportExportError error 6.)", which the Import Incomplete cover and the
// restore/export alerts show to the user. One user-facing sentence per group of cases, from this
// package's own catalog (`bundle: .locoKit2`, as RecordingState and ActivityType do).
extension ImportExportError: LocalizedError {

    public var errorDescription: String? {
        switch self {
        case .exportInProgress, .importInProgress, .importAlreadyInProgress, .partialImportInProgress:
            return String(localized: "Another import or export is already running.", bundle: .locoKit2)
        case .exportNotInitialised, .importNotInitialised:
            return String(localized: "The import couldn't be set up. Please try again.", bundle: .locoKit2)
        case .manifestUnreadable:
            return String(localized: "The backup's manifest couldn't be read.", bundle: .locoKit2)
        case .manifestMissingButDataPresent:
            return String(localized: "The backup folder has data but no manifest, so nothing was overwritten.", bundle: .locoKit2)
        case .missingMetadata:
            return String(localized: "The backup is missing its \(Self.part("metadata")).", bundle: .locoKit2)
        case .missingPlacesDirectory:
            return String(localized: "The backup is missing its \(Self.part("places")).", bundle: .locoKit2)
        case .missingItemsDirectory:
            return String(localized: "The backup is missing its \(Self.part("timeline items")).", bundle: .locoKit2)
        case .missingSamplesDirectory:
            return String(localized: "The backup is missing its \(Self.part("samples")).", bundle: .locoKit2)
        case .missingEdgeRecords:
            return String(localized: "The backup is missing its \(Self.part("timeline links")).", bundle: .locoKit2)
        case .invalidBookmark, .securityScopeAccessDenied:
            return String(localized: "Access to the backup folder was lost. Choose the folder again.", bundle: .locoKit2)
        case .databaseConnectionFailed, .missingLocoKitDatabase, .missingArcAppDatabase:
            return String(localized: "The old app's database couldn't be opened.", bundle: .locoKit2)
        case .noBackupSetsFound:
            return String(localized: "No Arc Timeline 3 backups were found in that folder.", bundle: .locoKit2)
        case .insufficientFreeSpace:
            return String(localized: "There isn't enough free space on this iPhone for the import.", bundle: .locoKit2)
        case .backupFilesNotDownloaded:
            return String(localized: "Some backup files are still in iCloud. Download them in the Files app, then try again.", bundle: .locoKit2)
        case .localCopyMissing:
            return String(localized: "The import's local copy of the backup is gone. Start the import again.", bundle: .locoKit2)
        case .invalidDatabaseSchema:
            return String(localized: "The backup's database isn't in a format this app can read.", bundle: .locoKit2)
        case .importCancelled:
            return String(localized: "The import was cancelled.", bundle: .locoKit2)
        case .placeImportFailed:
            return String(localized: "Importing the backup's \(Self.part("places")) failed.", bundle: .locoKit2)
        case .timelineItemImportFailed:
            return String(localized: "Importing the backup's \(Self.part("timeline items")) failed.", bundle: .locoKit2)
        case .sampleImportFailed:
            return String(localized: "Importing the backup's \(Self.part("samples")) failed.", bundle: .locoKit2)
        case .noteImportFailed:
            return String(localized: "Importing the backup's \(Self.part("notes")) failed.", bundle: .locoKit2)
        case .validationFailed:
            return String(localized: "The imported data didn't pass its checks.", bundle: .locoKit2)
        case .iCloudNotAvailable:
            return String(localized: "iCloud Drive isn't available on this iPhone.", bundle: .locoKit2)
        case .deviceIdentifierUnavailable:
            return String(localized: "This iPhone's identifier couldn't be read.", bundle: .locoKit2)
        case .exportIdMismatch:
            return String(localized: "This backup belongs to a different export.", bundle: .locoKit2)
        }
    }

    /// The noun slot of the two format sentences, translated on its own so each language orders
    /// the sentence as it likes
    private static func part(_ key: String.LocalizationValue) -> String {
        String(localized: key, bundle: .locoKit2)
    }

}