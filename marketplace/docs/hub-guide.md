# ToxIndex Hub

ToxIndex Hub is a subscription to Insilica's curated catalog of predictive models and
scientific datasets for chemistry, toxicology, pharmacology, and bioinformatics. Hub runs on
Google Cloud and delivers what your plan includes into your own environment.

| Your plan includes | Delivered as |
|---|---|
| Tools | Container images, each serving one or more predictive models over HTTP |
| Datasets | Versioned tables, loaded into ToxIndex |
| Documents | The source documents a dataset cites |
| Updates | New tool and dataset releases during your subscription |

## Your license key

Subscribe to ToxIndex Hub on Google Cloud Marketplace and complete sign-up. Sign-up shows your
license key once; copy it then. Keep it secret, like a password.

Insilica activates your subscription within one business day. Until then, the key is accepted
but includes nothing.

To add a key for another environment, or to replace one that is lost or exposed, email
support@toxindex.com. A replaced key is refused from then on, and credentials it already
received expire within an hour. Your other keys keep working.

## Use it with ToxIndex

Enter the key as the license key when you install ToxIndex from Google Cloud Marketplace, or
apply it to a running install as its [user guide](user-guide.md#apply-or-rotate-a-license)
describes. ToxIndex then pulls the tools and loads the datasets your plan includes, and picks
up each update as it is released.

## Pull a tool directly

The registry accepts your license key as the password. The username is not checked.

```sh
docker login registry.toxindex.com --username license --password-stdin < license.txt
docker pull registry.toxindex.com/<tool>:<tag>
docker run --rm -p 8080:8080 registry.toxindex.com/<tool>:<tag>
```

`license.txt` holds your license key. Images run on `linux/amd64` and make no network calls
once running. A pull of an image your plan does not include is refused.

| Endpoint | Returns |
|---|---|
| `GET /catalog` | Each model's description, input and output schema, and an example input |
| `POST /run/<model>` | `{"output": …}` for a request matching the model's input schema |
| `GET /noticez` | The image's third-party license notice |

To use datasets outside ToxIndex, email support@toxindex.com.

## Third-party licenses

Every tool and dataset records its upstream source and license. A tool reports its own in
`GET /catalog` and `GET /noticez`.

## Support

Email support@toxindex.com, or use [toxindex.com/contact](https://toxindex.com/contact).
