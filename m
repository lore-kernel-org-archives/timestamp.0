Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796118086;
	b=MECNoIyP9KijW9CkMwGaajyfW5+43y8pA3OOYOwvByeKazIwE4lPDwMK8YRNF2fw/T8s
	 ixgCOxN38KxXFlOvYfiKMG4QHHI24y3EbMTa2+UYxiteoaO2UQ1wrKfbZJkeAwVfypi+C
	 lf6SraoKqWT24fRIPrSJtS844tqetMRqmebIMbadqjljSMe9h9jPsJdiXg7/Q+fViXz84
	 ERU7x9Kfcyj/9FKU9JV2a4bjk9jxtauS5EtL1y2FOa/YPDEEIHOu9tICrXKb8Iwdd2Ac5
	 po6Wl89sZPDtcvMY6FnC1Ii93IBXRTWEVZOY9K9qCkFiYReUhpIqyVygwIIq8YqhXYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796118086;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5mv2A1FEnPC//d4fD/dw1tAMNAJvQfumUmOe+agm8iw=;
	b=vOb/hrpbOsViBmKOHN0RvJqIX4vPYiav5c/dr/kdbfI9q+Aedqbl0wt31vNcR8BZnOEq
	 yOcjyjn0xzMbjlPvIJcSGOz5csQuTfDjAXyP9BDBmHBUrekriBJ7oBWAsfWJKaqzj5ih5
	 XnxoL83oV2uNaQeiWAzQ6Ot1scTUbm2QC1sfo9TRcAN5I86IA/JUvbWOMITUA/5GPXtvJ
	 7vhn90c+93ir10psA6UDx53pCJw3C4YznJ+igb0b3wAt5+qpDCqIyedFLe/UBEzwxdtIQ
	 L21ard6apWnQRUO48aXGG7ARdY+G/o8pd4Ho8uXdbqVsEBEgU/8J9T1gJozkHxPPl3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lin+DnBl;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 284CB606A325
	for <timestamp@lists.linux.dev>; Tue,  1 Dec 2026 09:41:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 284CB606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lin+DnBl
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4af52002471so11908275e9.1
        for <timestamp@lists.linux.dev>; Tue, 01 Dec 2026 01:41:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796118084; x=1796722884; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5mv2A1FEnPC//d4fD/dw1tAMNAJvQfumUmOe+agm8iw=;
        b=lin+DnBlGGVnSkpCRMhgwfE6xo8bmFGUO2hDT48vwgngg9mb4DVUUc3u7qcBTaQQQ4
         ke7WRfjOr/hThZXbajp9Jg9knOv1wFlxXyU4YJhtKEeCqNzdJclOfV7t7t9VkcO8oD73
         a7eMb60ldpPGP1NXOg8f4KHEGgS2QKldK3bhClIoJsOlELsDU42PDfXYi7TWR2jmwniW
         MaWjug13sJ4oEbkJB1oZhKlr294xlqnM6QjK36o+6a1xt6sTSogfiInOF+plfnBXZQKH
         kiSKuye8VT9/FMe96ICE2gld6gN+S5R6UkV7iPh5UgLK5FDxNerkooXqv2hcz7XKHOZ3
         1EBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796118084; x=1796722884;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5mv2A1FEnPC//d4fD/dw1tAMNAJvQfumUmOe+agm8iw=;
        b=EH871QyZ0FCddPBGxN0bn1dSgJQoJ85tvDdqZ9ZCTYB0irCgKZC1R5kii81pR8oKtt
         blYK76ZxfIaBwzDI0GnsIR82D1lyiUQdaV1dvbdLho1MNXPnjleh/r1DkdSjxZ9/Zyah
         srBva6zHEAw1KDcS+FwLRyB5e1VGJaALin+q5OcFj0KoRBcQvMm7lnbCNjoDT5GM/rgA
         P0iY8jGYp819guYPN1CwxicFa8ma+PAgVCVYuDVVEpFpRxrDpdByxu5uK4/Y6SXkRH+P
         L05F3oE6zp/z1FJgzbvVY/sQotBLrKZD9kuC2LqZ1R+qQim85er2+yJqt8lcaV+81d1P
         S/GQ==
X-Forwarded-Encrypted: i=1; AL+hErFUXIn8mLb2EJlRFUrkbQPOmEV9UGPd8Qsq0wBeSWxNGqHARIf7L/iOixyQr2sq0pObwnGD9auy4zM=@lists.linux.dev
X-Gm-Message-State: APuU4Z+a40nsSius08tkoV1gbhXVpQn65jIOKvZ71xSMrkO56CLgBNan
	rAgdXkgxYk5bUDDzPml32Al5pW7nnc07IAY5d6D+4kipZBdG0sqwd+ME
X-Gm-Gg: AZFdTZehZ0dhyEqZsGYTqSUaxbu2P0DLDMDmhahefm1hlwlg0kqp3ZDWERZWBgEFSds
	E8nx1H1Dy/rMRQCLLLSoqSMGfcs5BoOix0Yj8FXtPMC3m/WFGoBLqwvHenXiIv8Woiy7O30gatg
	UtW9savwClKcql17EL33ju19tuhFnVDSvmJZ9XhseWCp+HL2ujaHY/d/dqhIiRz1/tXXau7B8wK
	2W7RBEWGq6+na47qRx5G9O4HrVuS89GIUj24DYHyse+cetUJSpyTUeaMBP+Ak1AXeUWHNgOjKcs
	hjsEGp4Vn/P/Q3FMNTeBfEczU9JJiEy/EfOCWN5j/xonMDr4JfOF39xj82n53Gy5YuZZV+Sscj5
	B1PMs2sUQtM6w+uXuzLOpPkiOItqYN1IZboUmS1dBkmK+G544a/5CH1SWzfA9JYA01a5XAfa0HG
	Ton5HG1qUcR9QO937MRlzme26/zWMGQAy4Zn9ZYpMYZ42hmgm9a4AOys/20yvhwZ9o2JCdwM4Nj
	uH5VvWX9wbgI52yu6iikyA/RSKxmZLYePET5dwcrMg+75K9NVlxQmmz0WtqqQC9TpOITvCDD7l7
	HPNTSd0qVj5+8i3YlvivjecuzoCui9T0pQKqULSoSqJCLKclAhiwjOUxOiFU3O1AMqTh5Rlmrd7
	SOuoCqTnJT8xdcm0y0uY=
X-Received: by 2002:a05:600c:154c:b0:4ad:5ec2:d3b3 with SMTP id 5b1f17b1804b1-4bb887f43d8mr701669965e9.1.1796118084432;
        Tue, 01 Dec 2026 01:41:24 -0800 (PST)
Received: from thomas-precision3591.paris.inria.fr (wifi-pro-83-006.paris.inria.fr. [128.93.83.6])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bb853b216esm1063939155e9.12.2026.12.01.01.41.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:41:24 -0800 (PST)
From: Thomas Fourier <fourier.thomas@gmail.com>
To: 
Cc: Thomas Fourier <fourier.thomas@gmail.com>,
	Dipen Patel <dipenp@nvidia.com>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	timestamp@lists.linux.dev (open list:HTE SUBSYSTEM),
	linux-tegra@vger.kernel.org (open list:TEGRA ARCHITECTURE SUPPORT)
Subject: [PATCH] hte: tegra194-test: Prevent free_irq() on failed request_irq()
Date: Tue,  1 Dec 2026 10:39:34 +0100
Message-ID: <20261201093935.8607-2-fourier.thomas@gmail.com>
X-Mailer: git-send-email 2.53.0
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

When request_irq() fails in tegra_hte_test_probe(), the error path jumps
to the free_irq label and calls free_irq() on the IRQ whose request just
failed.

Skip free_irq() when the request fails.

Fixes: 9a75a7cd03c9 ("hte: Add Tegra HTE test driver")
Signed-off-by: Thomas Fourier <fourier.thomas@gmail.com>
---
 drivers/hte/hte-tegra194-test.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/hte/hte-tegra194-test.c b/drivers/hte/hte-tegra194-test.c
index cca33868fb03..36865fe9342b 100644
--- a/drivers/hte/hte-tegra194-test.c
+++ b/drivers/hte/hte-tegra194-test.c
@@ -148,7 +148,7 @@ static int tegra_hte_test_probe(struct platform_device *pdev)
 	if (ret) {
 		dev_err(&pdev->dev, "failed to acquire IRQ\n");
 		ret = -ENXIO;
-		goto free_irq;
+		goto free_gpio_in;
 	}
 
 	cnt = of_hte_req_count(hte.pdev);
-- 
2.53.0

