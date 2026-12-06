import '../../serverpod_database.dart';

/// The base include class, should not be used directly.
abstract class Include {
  /// Map containing the relation field name as key and the [Include] object
  /// for the foreign table as value.
  Map<String, Include?> get includes;

  /// Accessor for the [Table] this include is for.
  Table get table;
}

/// Defines what tables to join when querying a table.
abstract class IncludeObject extends Include {}

/// Defines a list relation to load when querying a table.
///
/// Unlike object relations, which are joined into the query that loads their
/// parent, list relations are loaded with additional queries. This also applies
/// to nested list relations.
///
/// On PostgreSQL, those queries can observe different committed snapshots,
/// even within a transaction using the default read-committed isolation level.
/// To read a consistent snapshot of the parent and its included lists, execute
/// the query in a transaction with [IsolationLevel.repeatableRead] or
/// [IsolationLevel.serializable] and pass the transaction to the query.
/// Be prepared to retry transactions when required by the isolation level.
abstract class IncludeList extends Include {
  /// Constructs a new [IncludeList] object.
  IncludeList({
    this.where,
    this.limit,
    this.offset,
    this.orderBy,
    this.orderByList,
    this.include,
  });

  /// Where expression to filter the included list.
  Expression? where;

  /// The maximum number of rows to return.
  int? limit;

  /// The number of rows to skip.
  int? offset;

  /// The column to order by.
  Column? orderBy;

  /// The columns to order by.
  List<Column>? orderByList;

  /// The nested includes
  IncludeObject? include;
}
