defmodule SamlyRouterTest do
  use ExUnit.Case, async: true
  import Plug.Test
  import Plug.Conn

  test "content-security-policy header has no leading or trailing whitespace" do
    conn = conn(:get, "/unknown") |> Samly.Router.call(Samly.Router.init([]))

    assert [csp] = get_resp_header(conn, "content-security-policy")
    assert csp == String.trim(csp)
    assert csp =~ "default-src 'none';"
    assert csp =~ "report-to /sso/csp-report;"
  end
end
