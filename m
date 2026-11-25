Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795628628;
	b=HwnTlfDJyQM0mCuVOIXF5Q40f5F2j6tcTuvpS+WbthSAc1yngXJXS4Ry9C5xMlB+nh4p
	 rXF54s48KGfeyDWBXvrLX4HJolQDSw+J5fY34I2vBeumC9TM+D7XAd+mvVs7tBnwQxWaM
	 IhUpCA4ruwT9gED6i/eGYqSrG934DrcvuId56tZ3T5EKR0zEpGCnLmYTyZLQ0X3GJ4i2Q
	 9fsB0VKWsM+mVuPvJFGOfOIv61QD/R6RT4aQkrIBT1Y6Mfj5vJanjtxmfVIQuqZVMEt7N
	 E/865HKslKeSccjz+r0Ns7JPNFnlLS+TD/PI8Pfpl7XvV7hJrA82FgHw4Yjdm+2JsnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795628628;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=AEZzuYT8C4oRHvIGbJPW5yB/cStP84EHe32AuZXZ3/s=;
	b=Yya2yy0xFv2nYKjIJrClu9VOgdw5c+DRm7KmUJxLCncBkjN2N6iRRzQ+AcRQcoXaOZCp
	 du+6JchtPPaSH3zjN5m7UMxdHyMzjPIR5+uvwkU3QiHAiUUO+DtPLmhkwvqrMyKyKSoa1
	 IQdkb51VH19m1qyEBFX+lcUoB694+Apo2EPrycAl4cSf/ZpszqEiU13nBhsonZ3mMx+Iq
	 9NQp1h8xSU2f9CXdi5jV99gNIFWdADYIe3tRk1M4e5eOS/DFRq/lvc/GcO4Nth7ZYTKfx
	 zrT5JsQ1bkmt0BQzdx94rPCl9eP6ztI3+uKLlwnCg9XsQJeGu8wz0ABJPG6JGaQGpCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GbkcxvPp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AE95606A321
	for <timestamp@lists.linux.dev>; Wed, 25 Nov 2026 17:43:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GbkcxvPp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF68F1F000CA;
	Wed, 25 Nov 2026 17:43:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795628627;
	bh=AEZzuYT8C4oRHvIGbJPW5yB/cStP84EHe32AuZXZ3/s=;
	h=Date:From:To:Cc:Subject;
	b=GbkcxvPpz0Mg1e/28D7LCe8fAzx/i/bPNlX4eCEUVy/d/H3lTOfqOiMXfEAjAmwLE
	 Tvp7dm1ZilMor87AsBBQ9P48vcFhP+9KkfYn59BrdOeqK+AJ1NSAw729ja9rfN43Hj
	 jYSksq7bN/F17QRcsIatl/ZKd+HlSOE+hlAPBjgWs4QVZhxlNRbOlKSlhcHKjLLIVO
	 Cs+Yq06VBLAeLwco+lpG+FRVCeV5OHZPP10Ma74GW7Cri2+ADEm9Pn9WCrqBddwKWw
	 5CpVaENlFNKUuvIOdY521fvVh+d+PN2tp4NEpMUt0APU+q9mNmsyKOyUZgE8eFPNv4
	 CUMSU02EPo0Zw==
Date: Wed, 25 Nov 2026 18:43:45 +0100
From: Alejandro Colomar <alx@kernel.org>
To: Dipen Patel <dipenp@nvidia.com>, timestamp@lists.linux.dev
Cc: Alejandro Colomar <alx@kernel.org>
Subject: [PATCH] hte: Add missing const
Message-ID: <b4c24048ab117c79a6b6a43ee1b16bbcc631224f.1795628567.git.alx@kernel.org>
X-Mailer: git-send-email 2.55.0
X-Mailing-List: timestamp@lists.linux.dev
List-Id: <timestamp.lists.linux.dev>
List-Post: <mailto:timestamp@lists.linux.dev>
List-Help: <mailto:timestamp+help@lists.linux.dev>
List-Subscribe: <mailto:timestamp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:timestamp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:timestamp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="lctd6tj6gzq6iihk"
Content-Disposition: inline


--lctd6tj6gzq6iihk
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx@kernel.org>
To: Dipen Patel <dipenp@nvidia.com>, timestamp@lists.linux.dev
Cc: Alejandro Colomar <alx@kernel.org>
Subject: [PATCH] hte: Add missing const
Message-ID: <b4c24048ab117c79a6b6a43ee1b16bbcc631224f.1795628567.git.alx@kernel.org>
MIME-Version: 1.0

This pointer is derived from other const pointers.

Signed-off-by: Alejandro Colomar <alx@kernel.org>
---

Hi,

This was found by changing some <linux/string.h> APIs to preserve the
const qualifier in the return type.


Cheers,
Alex

 drivers/hte/hte.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/hte/hte.c b/drivers/hte/hte.c
index a42350348213..c0d83a14424a 100644
--- a/drivers/hte/hte.c
+++ b/drivers/hte/hte.c
@@ -506,7 +506,7 @@ static struct hte_device *hte_of_get_dev(struct device =
*dev,
 {
 	int ret;
 	struct device_node *np;
-	char *temp;
+	const char *temp;
=20
 	if (!dev->of_node)
 		return ERR_PTR(-EINVAL);
--=20
2.55.0


--lctd6tj6gzq6iihk
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsHHlAACgkQ64mZXMKQ
wqlf6BAApygpZjcc+DThMRGofBfjRKumFGARiQvXeAS6x7/Ndo5hw1rnFYXPoAYp
5+tIOq4VVfKagibt1SBqIjqcGFHPC23+p35uAl7ZGhdAUlFCCLzioGHoXLVuBJNE
4zveihLRdTbOUjVUFXrmonb3bArcIuxIrNZqyPOTgvaLFYOadyrW+ZxCQiODhIq3
yhxhAkxEEXbuJ4LvrVz585rYrxDWsPUWt1+SUXql08L7PeuinyjPL54hp0nc81RV
9i+AkjkVtT6ht574baxIqUl8hIhGBYrX5dofvHmIWs5kf0VETOjkk4X8MCKyh1HA
qtBzzly2ziqsW6SGwLpOB5D9PhjiNOTGlA4/nt/D9t96wxNDvlrH9WdzpqVBzOCu
j2zByZfo/tdbl8UbclfqHjPAGYFvRb5tBKM8JY/Zu5kVlPHCh9mdOQ0N8EuUsYya
pIHfJaT18KlM3Z1EoZAANpZzTiZmRF1IxJ0/q5EEUO1XTcVIrmPkwSObi9ByO+7I
/cjlYNgjgXiXZX85VcNIyH7KlXxPU2KhiMVTFSMUIG/kXBSJ/MLMTs4PG/2++Eg1
po09KmEBugKelmFK+UqaYXeZzXX8pKLQTu278+Q9n84j58r4FLpNeMI8SS5raE5M
GQP5hoK6SEsOyDM79tZTWwH7QKzAzsS7TLBbeb0cljN6wkY/L3w=
=cW/q
-----END PGP SIGNATURE-----

--lctd6tj6gzq6iihk--
