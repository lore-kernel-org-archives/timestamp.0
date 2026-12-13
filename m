Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797190156;
	b=vtc3tely8J5G1t/g8LIo+0uZknmFRP2jcEtPCk23Aiix0XELKnP/tVr7qAJjryjAuxFq
	 pHTTTX7Fp0iGbAdITt5b0n4nj6YtchoGRanChlFnetnv2p7Ypzf6tMcUMZh27W0adyoZZ
	 4ww3tZg+tum1it9ifxvNEfA5WJYeIcBII7RAOBWo7wxNL+sdnVC63BVZKWXHtCM8Yn5a3
	 HpQYjgwzzUjNvjtsiZOtwAHzC4OktrV32NlOGZu45uKplL/7sNKqgSxGKK7OPJhOQC2Rg
	 ZmVQGtz18IAZNnzGrsaAxQBceUH8EhkZT6mkc39bn8jTjxS8F5k7l0TWFhoAFuhuyRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797190156;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=s9D/qvaPgFtPnGcfQ874XZhnzQWdsBnoIGscNj06RkU=;
	b=ZLgvCRJUGlyzu9HUvfUgQUBGcwcnOsG+Gq6MSWKQdUk1XQGGjzXAJmLxhz4n/y4ofsOv
	 WxwQxdCe85L0+GTLpqNwk0hVxPOKeF4dCHv8m9cv7rH2/b4q0mkxSB4WveGMCPD/oCiFE
	 fpiVv4axa5SURkyeU94uER94w9Fa1TX4iFdCgoFXVldNt/YpnPEoLtxnT0YDZL1nUlUd/
	 N+Sp5EgdqTNT5ARy/tMaJ31k9fJUk+q3/WFGpIPRLj2PcDhxy5Uxd8TEIR5neCKzICgRe
	 4W22PEmW7wlIDUaLJVqtGBtXdONkLp0yPYbIVMEGl7as+y64KiGYIxheN3GZE8jTUwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OBGJNP+i;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FE37606A327
	for <timestamp@lists.linux.dev>; Sun, 13 Dec 2026 19:29:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FE37606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OBGJNP+i
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd81927addso1975915e9.2
        for <timestamp@lists.linux.dev>; Sun, 13 Dec 2026 11:29:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797190154; x=1797794954; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=s9D/qvaPgFtPnGcfQ874XZhnzQWdsBnoIGscNj06RkU=;
        b=OBGJNP+iCzgRH2C24c9PKd3CBDM2zbawmUs+ZVT2o4gsppIG5XmSIt/LhK3yqkvVu7
         CaK2Eakc51P7PAR/YW0F6TIZV5uTU2Z0CcRgGVERN0ntSsKNB4UwExms1dT7EgZ8wRJU
         z2ywYKAVntW1k3MuxluP1MBGOisDyJkh9KFGXQ0n7Nrnup7nUoOinK7lV8ZYpZR++dzG
         m8zhAWA77MV3w9crS3Ut4haOjgxyRm9UKaSJ9sWue8XVQVXdpmZvrJgDAQD+x2StL9mx
         tkneko1iFicjFU2/uRNX0jB3NBWYOqybnCreksPCaUoMm7ab6Si9TfI72u4a1J4XuUff
         u1Rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797190154; x=1797794954;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s9D/qvaPgFtPnGcfQ874XZhnzQWdsBnoIGscNj06RkU=;
        b=SpWJ6brblbMky4SnR76NYkGeE/c9TI1BEr/LAE/rc2p2PmJ40g1k8hqtp+CyFWza32
         k58u6o14JyicwvdFy/+NJ329b+Wx7kRVbpzLExeO4eAvLHHoA+HsWjjqzdtg/tmysNPX
         UmySl/ZdOPIZI/4I9GNLnj6iHsq9PgCB9qelwlTE65azctTLzj/AZ2wTjR6OdloizHrP
         GVMA3wmTnLjck5Wh5miWhvl4IG8wL31oJhxs9lRMCrooN/hyLe3IpPGGjo7eD2cIQn3W
         cK137nSFopsCp+xDsc8x8iOQqOjdRD0w2TaZ7+1+cQwXaJ9cTT+iwJNCrNIoEZe01C90
         Oxaw==
X-Forwarded-Encrypted: i=1; AL+hErECHznA8I4dhScWRcVXPxAGpZ04YT6ZL4shfFkcgPzOfTvgsfz0huf0fF71snG/QldzuMpxRaLHXAs=@lists.linux.dev
X-Gm-Message-State: APuU4Z+uSrugBCCRcHQchCYuFg5+Ca/l1zvAjxBBBkMcogygJhf3jzZX
	pWWjnGELd0kx1NSg/UwS9cWJAerKaNd4al1NyxY3JWSRaum8QGcIGMjh
X-Gm-Gg: AZFdTZeKmF8k8TCkhDPiQsec9OP3nXAEBWXcQiViQuWDah5KeA4HJMsCQ2lyeVGiq07
	3dnjShP7X38lFJC0Sqyp5FdjB1iDJnEqZoKZ3cX7Wd9tYbjHTOfjZGbMhKWHeLVFNQSHUGpWYEv
	FmS3BQ6NNtZ5p5oOMQKYL5SFv7yti0m49hzI+AUgy95aQp/MAdvkcvf76LbHDJABAZK1dDv4ZWe
	19kWZ3iLkT1ce6eX8nYBvBwM1YbIkF8OFUeezj9z0WhU3G+RIcPZtYSkKG+M7fnGpROCWnRXuv/
	4zCIRzg2Qhe14fgIx0bKKl1FNIbNHz5WbU81Wdr8WfHMyHfV8omUnp5SVMQbup/s0tprzkPfNrG
	n16fgpQZhtCIDWueklPZbhXzumDa+MwCfgA4Y/y+j4yr2eIFEPcBUSqYH0wMwyBf5J+6Yg+BOuH
	FQ3ofjlTg93sMwLcW/Y/T13iwCDCDzNOu9rruo9LFzCPJzYyRoSlPrZUGvsRODrrEQz23tqAArW
	oWCcfKrC81Hib6gFYwCcvF7+Y6z74ThHN43I/0m9TFz0OrpH0YE2ezr0XUb0MpEV4ccPtgZTAh2
	F4q8JVFEqzmaX+JCiSgMzWb84llLbxEEosuMKTFWpRS3HXSj2qJJ4qQX634GiiHVRtHBfJH3c6c
	wFZc5Dw==
X-Received: by 2002:a05:600c:c173:b0:4bb:e7e2:ad1b with SMTP id 5b1f17b1804b1-4bc34d3e59cmr83291805e9.6.1797190153883;
        Sun, 13 Dec 2026 11:29:13 -0800 (PST)
Received: from localhost.localdomain (DSL212-235-35-45.bb.netvision.net.il. [212.235.35.45])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d82f1a9sm4998180f8f.59.2026.12.13.11.29.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 11:29:13 -0800 (PST)
From: Eli Gavril <eli.gavril@gmail.com>
To: Dipen Patel <dipenp@nvidia.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>
Cc: Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Kent Gibson <warthog618@gmail.com>,
	Andy Shevchenko <andy.shevchenko@gmail.com>,
	Josh Lafleur <josh.lafleur@outlook.com>,
	Alon Bar-Lev <alon.barlev@gmail.com>,
	timestamp@lists.linux.dev,
	linux-gpio@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	Eli Gavril <eli.gavril@gmail.com>
Subject: [PATCH 0/6] hte, gpio: fix HTE line release and reconfiguration on Tegra
Date: Sun, 13 Dec 2026 21:29:04 +0200
Message-ID: <20261213192910.2934104-1-eli.gavril@gmail.com>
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

These fixes came out of testing the HTE CLOCK_REALTIME series [1] on a
Jetson Orin NX. That series depends on them, but they stand on their
own.

Patch 1 releases the HTE line when its request fails; today the line
stays unusable.

Patches 2, 3 and 6 stop timestamps from reaching a consumer after its
line is released or before it is enabled. Enabling or disabling a GPIO
line in the Tegra GTE can capture a timestamp of its own, which today
can show up as an edge that never happened. And once a request is
closed after its GPIO controller was unbound, the next edge calls into
freed memory.

Patch 2 also fixes the crash Josh Lafleur reported in [2], where a line
is released while its secondary callback's work is still queued. Like
his patch, it stops timestamps once the release starts; it also flushes
the work whatever HTE_TS_QUEUE_WK says, even when the release fails.

Patch 4 keeps gpiolib-cdev's seqnos across a reconfiguration, which
today silently drops events; it depends on patches 2 and 3. Patch 5
stops the Tegra GPIO driver from reusing the trigger bits of an earlier
interrupt request.

A failed release is still terminal for the line, and the unbind case is
made safe, not recoverable.

Tested on a Jetson Orin NX (Tegra234) with a 1 Hz PPS, on 6.18 with the
patches backported, with v2 of [1] and without it. Every event had the
right polarity and a consecutive seqno, also across reconfigurations,
and none was captured before its request was enabled or delivered after
its release, also after a GPIO controller unbind under KASAN. With
patch 3's filter switched off by a test-only switch, spurious events
reached user space; with its wait in the release switched off and a
delay added to widen the race, stale ones did, but not with the wait on.

Not tested: suspend and resume, Tegra194 and Tegra264, the LIC GTE,
debounced HTE lines, requests of more than one line.

The code and messages were drafted with an LLM coding assistant (Claude
Code, model Claude Opus 5.5) and reviewed with two further models
(Claude Fable 5.2, and GPT-6.3 Astra in GitHub Copilot CLI); I reviewed
and tested all of it.

[1] https://lore.kernel.org/r/20261130142435.1292201-1-eli.gavril@gmail.com
[2] https://lore.kernel.org/r/20260930-hte-crash-v1-1-baf61530800a@outlook.com

Eli Gavril (6):
  gpiolib: cdev: release the HTE line when its request fails
  hte: stop delivering timestamps before releasing a line
  hte: tegra194: drop timestamps captured before a GPIO line is enabled
  gpiolib: cdev: keep HTE edge event seqnos across reconfiguration
  gpio: tegra186: clear the trigger bits before enabling timestamping
  hte: tegra194: stop GTE capture before disabling GPIO timestamping

 drivers/gpio/gpio-tegra186.c |  5 +++++
 drivers/gpio/gpiolib-cdev.c  | 25 ++++++++++++++++------
 drivers/hte/hte-tegra194.c   | 40 +++++++++++++++++++++++++++++-------
 drivers/hte/hte.c            | 18 ++++++++++------
 4 files changed, 69 insertions(+), 19 deletions(-)


base-commit: 09a36f3815fa2b8b490d085bd52abe1817fe9b25
-- 
2.43.0

