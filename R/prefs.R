#' Read Preference
#' 
#' Reads a user preference, useful to remember preferences across different R
#' sessions for the same user.
#' 
#' User preferences can have arbitrary names and values. You must write the
#' preference with \code{\link{writePreference}} before it can be read
#' (otherwise its default value will be returned).
#' 
#' @param name The name of the preference.
#' @param default The default value to use when the preference is not
#' available.
#' @note The \code{readPreference} function was added in version 1.1.67 of
#' RStudio.
#' @seealso \code{\link{readRStudioPreference}}, which reads RStudio IDE
#' preferences.
#' @export readPreference
readPreference <- function(name, default) {
  callFun("readPreference", name, default)
}



#' Write Preference
#' 
#' Writes a user preference, useful to remember preferences across different R
#' sessions for the same user.
#' 
#' 
#' @param name The name of the preference.
#' @param value The value of the preference, such as a logical scalar or a
#'   named list. When updating an existing preference, use the same JSON type
#'   as its stored value. For example, update a preference stored as a named
#'   list with another named list.
#' @note The \code{writePreference} function was added in version 1.1.67 of
#' RStudio.
#' @seealso \code{\link{writeRStudioPreference}}, which changes RStudio IDE
#' preferences.
#' @examples
#' \dontrun{
#' rstudioapi::writePreference("example.enabled", TRUE)
#' rstudioapi::writePreference("example.options", list(enabled = TRUE))
#' }
#' @export writePreference
writePreference <- function(name, value) {
  callFun("writePreference", name, value)
}



#' Write RStudio Preference
#' 
#' Writes an internal RStudio IDE preference for the current user.
#' 
#' RStudio IDE internal preferences include the values displayed in RStudio's
#' Global Options dialog as well as a number of additional settings. Set them
#' carefully; inappropriate values can cause unexpected behavior. See the
#' RStudio Server Professional Administration Guide appendix for your version
#' of RStudio for a full list of preference names and values.
#' 
#' @param name The name of the preference.
#' @param value The value of the preference.
#' @note The \code{writeRStudioPreference} function was added in version
#' 1.3.387 of RStudio.
#' @seealso \code{\link{writePreference}}, which can be used to store arbitrary
#' user (non-RStudio) preferences.
#' 
#' \code{\link{readRStudioPreference}}, which reads internal RStudio IDE
#' preferences.
#' @examples
#' 
#' \dontrun{
#' # Hide RStudio's toolbar.
#' rstudioapi::writeRStudioPreference("toolbar_visible", FALSE)
#' }
#' 
#' 
#' @export writeRStudioPreference
writeRStudioPreference <- function(name, value) {
  callFun("writeRStudioPreference", name, value)
}



#' Read RStudio Preference
#' 
#' Reads an internal RStudio IDE preference for the current user.
#' 
#' RStudio IDE internal preferences include the values displayed in RStudio's
#' Global Options dialog as well as a number of additional settings.
#' 
#' @param name The name of the preference.
#' @param default The default value of the preference, returned if the
#' preference is not found.
#' @note The \code{readRStudioPreference} function was added in version 1.3.387
#' of RStudio.
#' @seealso \code{\link{readPreference}}, which can be used to read arbitrary
#' user (non-RStudio) preferences set with \code{\link{writePreference}}.
#' 
#' \code{link{writeRStudioPreference}}, which can be used to write internal
#' RStudio IDE preferences.
#' @examples
#' 
#' \dontrun{
#' # Get indentation settings
#' spaces <- rstudioapi::readRStudioPreference("num_spaces_for_tab", FALSE)
#' message("Using ", spaces, " per tab.")
#' }
#' 
#' 
#' @export readRStudioPreference
readRStudioPreference <- function(name, default) {
  callFun("readRStudioPreference", name, default)
}
