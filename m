Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797190293;
	b=RhRrizuXo8fWFBTf8QEfD9eIjF3wptPh5RNDmCy20KeB0+MBWLIfEiJWImqYZop5UAb1
	 m1pm1IXurQEap3VIVMRY1Sh08B66DaY8OZ7Dgij9XXzU8R1zeRRo2tHOwDTrZfj/yL0w0
	 crINHJ9QzzdpLCK/7wBsSkXFFAZqG9iqD9smzSDN0ammO36XS8KMpafKhJ4alsqp9cNh9
	 5D6wV2Qxgt6haqS7ehXHeqeNCZEkrlaz4xU3ns13IOSC8Bce0OnajTgjMC3AA6DLtx2fV
	 Fgr6HtDbTqAF/XDF7ye0NAMXm0gfWQLKAulAlAps4mdcjeFz7W+gbxWLFOmDr4Rt8Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797190293;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mzP2+HO2plhkTZWgsXkpma61FpF+04Zn878DwCauBg0=;
	b=aOv4QBMZpF33xNAmQa13pl7juggcR6lFmfIE5F9+P1Vuq1IjoPaQoRyNied1NmeM8xAH
	 WL5mZtmCkqyS/v5jNlr8XPJ9WyCzTuAIkU4Rf3K+b/sS8t/8d6LtT6pcg1kt+dUHKH11s
	 oJHLrmd34mACcnsKo2BZ0xJqCRt35VVwpHqJQ4MnTnd0DTx9bm7Z1aOjevSUUGhHfZn0y
	 7ie+ldcsrJMyDwMDjQGiWmKBVVvbrsVj2r21sTZRI5R59Igcsgal3pipIw+3P01LtVA2g
	 lt7oGDjTQnsWrii3YYN35LIQ7bKtmKRQLJh/cle+/YY53cjCBhYCxI8QhygblUKcYlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AXowqzZH;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F412606A31D
	for <timestamp@lists.linux.dev>; Sun, 13 Dec 2026 19:31:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F412606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AXowqzZH
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd81927addso1985385e9.2
        for <timestamp@lists.linux.dev>; Sun, 13 Dec 2026 11:31:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797190291; x=1797795091; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mzP2+HO2plhkTZWgsXkpma61FpF+04Zn878DwCauBg0=;
        b=AXowqzZHkVgcPG7gNoRF/06KMjOwsGCrPRKrD2UDK0MaEJC12bETqzOvPRnSzfdfRP
         qk+pnw/XMtI9y4LmCyJF0yxJoc/hM8wfulOOfqpz6UIUOysP6X+goifF1Fqpzqd79UnC
         3ldngQt1YtwzgeCSqA3u/gPBiXMZhCMhNa7uo1Kb/6BQ0W4TqYZw93gw7ZuUDaEHzBiN
         J/Fu+aVG5DXUCVBCHfRElhoQtHM0xgCfpkCaYFbijdLZKhPFUpW7z8aTw/hWnFYqorp7
         Gf+knrX6X35OmIjROmmIFUM2x/JDIV1Ox1VJ0dWuUamZ6UT+N41SfWe4RxdUSz8kHF8y
         vmaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797190291; x=1797795091;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mzP2+HO2plhkTZWgsXkpma61FpF+04Zn878DwCauBg0=;
        b=PkA1yGNEtKpsUceUyDHqfDYlbqejaXseEfCDxST4HPtOQpqMxBt92OG/3nt6KlJavn
         qjWCOcn6zNm6LyZQrE6ToTlRLYmwjWjx9qpC0vIdKCSOznpusqL+LeznoGG07XMleQ95
         IYUSy8Z3tQHB1dZ2YHEFUfRyWFHp5PX7V0djgA0e/Mc2Kf5G+Rreh5AV1+ZyNzmyYenZ
         LmO47QEhHWbbX5rsZ86bSa3W6BbAiRaCJe3PocgxEPP31jlvxj6cwVNuXv0SYLySizS9
         2v0Dz/gaHgjiWr91Kszd2tckncDC3afrkU9NIzpQ9bGq4wZT2VtDAD9LKTIWwwuDE8q/
         w2hA==
X-Forwarded-Encrypted: i=1; AL+hErHXtdd1J1xXXWzVDVdfeZkDRGllgYeVE76o+hwB9kWdq58HXnXuB9qpDDw3XRarmW+3pi9Gs0qoS7c=@lists.linux.dev
X-Gm-Message-State: APuU4Z+cbrpgWSzWHYJ9ItTmjA1vbb1ZvPnnuGODjovDKl98dS/izpzr
	maDcZ3Oykf58GOMtrbUQH4STymGk8Mnl4fcfkOT07ZCHmi3MhP9El10+
X-Gm-Gg: AZFdTZfBe1MebaqbUXDI3jSKizalwzuD4/M31D0kC3uR8ITbT9f5DnUqW7z7SOYA0IC
	rDa/mr0Jaukw2KnqN8qkQO+c91hH5e6aP8HcxJHt9/V4d3oagLSdaT4JqtZYuf8IDNpx4U4soxL
	hz/S5+AzB6guBjL/afuGC39uFYwEvGRTulq1MEy9qmPa8jnPgFH671XnoLBP41/1suVKCfwkAc2
	TnVRBylsdkSUtC69Z36Vw7J3NLz3+xM6+g5VDPWQC4XYyLCalCA2GSxmH5CBpuKZAtEYdyIotqx
	0gZxmPYtghdwHUybIyxGWMWBVHfLW2+pKyGzZ1grkgUzyehlgbYZ0ouh8MMRuCruJTc472IXRik
	jz+FmoeSm2BDkZpFDNZP+ynDpaXfcEHkdDk3ol0XWujqxTUR0gBQG3OmqapVIyF706src15zxKw
	J9T0/fyjpFAgU4qadFYy3TwKLHABDlPw+/5iKziJkenplp2S4ndrj4DZc+7rEz821OXMClrkV8s
	WO0QYQl3e0d216Je5dnxiv8mGn1nUVaLijy76tAZ7UokBsoqO9RUyiIOpUXK9XW4yM5S+YIUNgn
	LCHTjCR+0QU96dodgasB8KP0rFYKCm7N0QDJekTl8DH/7qYqDFkZc5bghyuTw48Ej8Om3M4Kcv9
	pw77+
X-Received: by 2002:a05:600c:4ece:b0:4bb:be79:2d with SMTP id 5b1f17b1804b1-4bc34d4ee9dmr95059915e9.12.1797190290441;
        Sun, 13 Dec 2026 11:31:30 -0800 (PST)
Received: from localhost.localdomain (DSL212-235-35-45.bb.netvision.net.il. [212.235.35.45])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28aef2adsm133560905e9.4.2026.12.13.11.31.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 11:31:30 -0800 (PST)
From: Eli Gavril <eli.gavril@gmail.com>
To: Dipen Patel <dipenp@nvidia.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>
Cc: Kent Gibson <warthog618@gmail.com>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Alon Bar-Lev <alon.barlev@gmail.com>,
	timestamp@lists.linux.dev,
	linux-gpio@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-api@vger.kernel.org,
	Eli Gavril <eli.gavril@gmail.com>
Subject: [PATCH v2 0/4] hte, gpio: HTE timestamps in CLOCK_REALTIME on NVIDIA Tegra
Date: Sun, 13 Dec 2026 21:31:23 +0200
Message-ID: <20261213193127.2934478-1-eli.gavril@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: timestamp@lists.linux.dev
List-Id: <timestamp.lists.linux.dev>
List-Post: <mailto:timestamp@lists.linux.dev>
List-Help: <mailto:timestamp+help@lists.linux.dev>
List-Subscribe: <mailto:timestamp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:timestamp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:timestamp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

HTE supports the NVIDIA Tegra Generic Timestamping Engine (GTE), but
only in the GTE's own counter time, not in CLOCK_REALTIME, so it cannot
be used as is to timestamp a GNSS PPS. NVIDIA instead uses its
out-of-tree nvpps driver [1], which reads the GTE through HTE but
reports through its own character device rather than the GPIO API. This
series adds CLOCK_REALTIME timestamps to HTE and the GPIO API.

Patch 1 renames the HTE line flags, patch 2 adds a CLOCK_REALTIME
timestamp that a consumer requests with a new HTE_TS_REALTIME flag,
patch 3 provides it in the Tegra194 GTE driver, and patch 4 returns it
when user space requests HTE and REALTIME together, which is rejected
today. The series applies on top of the fixes in [2].

Tested on a Jetson Orin NX with a 1 Hz PPS, with this series, [2] and
eba302268a01 ("timekeeping: Provide ktime_get_snapshot_id()")
backported to 6.18:
- The timestamps matched CLOCK_REALTIME at the edge within one 32 ns
  GTE tick, and within 80 ns in a run where CLOCK_REALTIME was slewed
  by 100 ppm.
- HTE alone, REALTIME alone and no clock flag still work.
- A request for HTE and REALTIME fails with EOPNOTSUPP while the
  clocksource is not the arch counter, and an open request gets zero
  timestamps until it is again.

The code and messages were drafted with an LLM coding assistant (Claude
Code, model Claude Opus 5.5) and reviewed with two further models
(Claude Fable 5.2, and GPT-6.3 Astra in GitHub Copilot CLI); I reviewed
and tested all of it.

Changes in v2:
- HTE_TS_REALTIME and supported_flags: the consumer asks for the
  realtime timestamp, the request fails with EOPNOTSUPP if the provider
  cannot give it, and the provider computes it only for lines that ask
  (Kent). An open request still gets zero timestamps while the
  provider cannot correlate, as when the clocksource changes.
- New patch 1, renaming edge_flags to flags.
- Tegra: fail with EOPNOTSUPP when the arch timer is not the
  clocksource; pass the GPIO driver only edge flags.
- gpiolib-cdev: toggling REALTIME on a line using HTE restarts its edge
  detector.
- Based on [2].
- Dropped Linus's Reviewed-by, as the patches changed.
- v1: https://lore.kernel.org/r/20261130142435.1292201-1-eli.gavril@gmail.com

[1] https://gitlab.com/nvidia/nv-tegra/linux-nv-oot/-/tree/jetson_39.2.2_GA/drivers/nvpps
[2] https://lore.kernel.org/r/20261213192910.2934104-1-eli.gavril@gmail.com

Eli Gavril (4):
  hte: rename edge_flags to flags
  hte: add CLOCK_REALTIME-correlated timestamp to hte_ts_data
  hte: tegra194: correlate captured timestamps to CLOCK_REALTIME
  gpiolib: cdev: report HTE timestamps in the CLOCK_REALTIME domain

 Documentation/driver-api/hte/tegra-hte.rst    |  7 +++
 .../gpio/gpio-v2-get-line-ioctl.rst           |  6 ++-
 drivers/gpio/gpiolib-cdev.c                   | 47 +++++++++++++------
 drivers/hte/hte-tegra194.c                    | 30 ++++++++++--
 drivers/hte/hte.c                             | 11 +++--
 include/linux/hte.h                           | 24 +++++++---
 include/uapi/linux/gpio.h                     |  4 +-
 7 files changed, 100 insertions(+), 29 deletions(-)


base-commit: 09a36f3815fa2b8b490d085bd52abe1817fe9b25
prerequisite-patch-id: b7e0cefa0178cb82e92cde8e4e25a39ada2ab5c7
prerequisite-patch-id: 5e6254bde2935fdf181aea315d6a4ad3d001a53f
prerequisite-patch-id: 7afc0a150dc624594fed8d499bf2a2544222283b
prerequisite-patch-id: 5d74bddbc002ea4bc98603a459c928b2f2d00dc3
prerequisite-patch-id: f9d918a8534885720f694a8ef65a561d404160c7
prerequisite-patch-id: 247b6aca75fc0337bf49601f9a74d029753c6d9d
-- 
2.43.0

