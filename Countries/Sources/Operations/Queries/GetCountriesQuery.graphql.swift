// @generated
// This file was automatically generated and should not be edited.

@_exported import ApolloAPI

public class GetCountriesQuery: GraphQLQuery {
  public static let operationName: String = "GetCountries"
  public static let operationDocument: ApolloAPI.OperationDocument = .init(
    definition: .init(
      #"query GetCountries { countries { __typename code name emoji } }"#
    ))

  public init() {}

  public struct Data: Countries.SelectionSet {
    public let __data: DataDict
    public init(_dataDict: DataDict) { __data = _dataDict }

    public static var __parentType: any ApolloAPI.ParentType { Countries.Objects.Query }
    public static var __selections: [ApolloAPI.Selection] { [
      .field("countries", [Country].self),
    ] }

    public var countries: [Country] { __data["countries"] }

    /// Country
    ///
    /// Parent Type: `Country`
    public struct Country: Countries.SelectionSet {
      public let __data: DataDict
      public init(_dataDict: DataDict) { __data = _dataDict }

      public static var __parentType: any ApolloAPI.ParentType { Countries.Objects.Country }
      public static var __selections: [ApolloAPI.Selection] { [
        .field("__typename", String.self),
        .field("code", String.self),
        .field("name", String.self),
        .field("emoji", String.self),
      ] }

      public var code: String { __data["code"] }
      public var name: String { __data["name"] }
      public var emoji: String { __data["emoji"] }
    }
  }
}
