Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797190157;
	b=eGl7GweTIIuqoaCQ0E0DLRThNXYOBVS7+YkP/w3w/AYNmZFVjav8FW+TKmL8RhIovXco
	 saX4TcVnT7z0SAuY5uiNFyz4EtdkVjZeQGJJoVc2VqpETcWEdK7Nbny1YWlEoYSaSXy20
	 MvH8ceNu5E4oQ+2l6Voxirefg6TsQOm/yWypc2uDXnaf5J/n/20X+GQr1VkSBFYhlSnLf
	 fLsSroH9CTDJr8ca2sriWt0w5/SwZPSTxjpFXmpdyYMnKv5rwsS/12aCBtGNDSXq32v9W
	 AMcXoFVsALHXTHOn6xHNKUoNvB4/XF31BhH05oPzWd/uxzlQWIxCAzPTDbpaMIePJuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797190157;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JwUl3u680a4E6ub9DPrVWF+wrvShjpZGp7cExUfBnzg=;
	b=HF2dllR9QxZDznWm5I3nzV3W3qa2G06LnDegXXvpqaQiNYNEv37EQxQ4ZsD48loaX9q+
	 quZulRPGl/fsFnYQub+oBASskrdjzJHGq66H1RZ5DMw704aLhhdXawETF5MjbrOlibmLm
	 k81rn1QrfjUsH19i21JYWIX/UONUxHqd+nuyDwOCh4Xm/dXzK84Q8SOA83vH60AiV0NfO
	 P9lFJHAsS3Ustc3hr+6hsC+D18xzTrBqcYbSyd7ExOgRsos+tJnb1xHLn/TvOvDT9aMXt
	 UiM1gq6PeWwMG/S+j1BaRvqExzJ4mBF7hAenT8wrITMqcf3jz8r5OvYagCeKSekFqBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="zLsR/f5v";
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CB3C606A329
	for <timestamp@lists.linux.dev>; Sun, 13 Dec 2026 19:29:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CB3C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zLsR/f5v
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a357b1c649so1368783f8f.3
        for <timestamp@lists.linux.dev>; Sun, 13 Dec 2026 11:29:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797190155; x=1797794955; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JwUl3u680a4E6ub9DPrVWF+wrvShjpZGp7cExUfBnzg=;
        b=zLsR/f5viOI01FDbzPHm3tU9u9WMJUGQdtdsAEC9YdKl+arhM2HsB8cH6R6uiTD2LF
         c+65rGg8JpU23HFQwzTokWswHNZ+8Oav7EqfoaL2JSVN9+kFJlJ4Hyotjvyz8D3XaDa6
         Gr35tUp7eAWtmDxw7+tBaALQ7HDjOespAAk/DVPI0rS92PdsYbj9pa9DV7UeupWeLznf
         fCxMOo3NACtY4OdAbiNgQM1fs8aEqTxrHAyD9Jpj6HskmlUAg3tkagjMD4GgxnNZB8ay
         xihCwWiuDlhOZUlE7jzkXeuPFNiCYUGsmxCrMt1ijZj/R90RmJh6CoNUykhfw620QCt1
         TBIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797190155; x=1797794955;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JwUl3u680a4E6ub9DPrVWF+wrvShjpZGp7cExUfBnzg=;
        b=adrL+SBmj+I0aao2RusFZQWbSBAxHiyd5KL0QT6w06LWPANf6oKUn/TrE50oIhfVMa
         dcN+dQJGU9X7YsIfho+s4qxijIZxEy0dX9p3VzgUD7LxpbApX1cPYhqqtun5fVmxR/Y7
         NS9oiSD7dMINnFQqEaOVMFmydLzlTO17XU5+aJ8yuvzOJVHK2JGtKhBWsfIQLEVULdSZ
         YXIAXGTd9xcdwcJsbE0csOtJPlTnScJx6q1S3vTl5cQ/T3AThVueLAsFx1XLXovL0M1K
         2wqJbROIhCD+wk5t9iKkUiHPrIW0AV8D5eZOuJHv3D1AhwI7vtWUVIh+rTJNMo97tlYN
         YJLg==
X-Forwarded-Encrypted: i=1; AL+hErFasc8bPxX5ziXJtlpdJqYhafCVDbTjSZX9h3XVlHwbanD3RWv6UBzDmPfTz7T+acXTLJEDqWDkYnE=@lists.linux.dev
X-Gm-Message-State: AB4q+uFRGaKRovglkXfBvBygTPwXnTMUF7332boNVk13LM7FD5Z3FsyB
	2DrQCPuTioYHprAnN8USzKFN0WO11Yh6CgmAoVbCjQbfnpfcjQzhPJer
X-Gm-Gg: AZFdTZcDRbhvxn9L7vBX7xB3XQdGaWC8VXo94ojhEjHcxrlpiHV8s1GWWUNm9GSRwpd
	dyqJ+1ZrYqGZB7rZd36bC/3T6IIBQ+WdFeqBEqY1Nx/SzB1Iakvo0j1RjREqvNCicL1mxJt6IYL
	5ezh0F6kRfBMZ4nSFGmieZa8tpxPV1j54TaukyryrtgNB6EZi6bi4ojMlsmlv1KXd2SFh3jWvGb
	QUkaSHYxSpb0BVRy9AvXisEMiJUPSUOmdsWyc7FkwYW6VN4vfaDMPpbqBss8JovOK77+YBMqg3+
	4sv7ZJIYkTgryaY3vAsEB2xAvsYU3G/wlu8ZDOKTaDEtQyteR+4Cv1mujPe/R4rgI2BwmWGpAmP
	rDOMKEOsvjJ+Ku/7dUgi2JqUak+SSi9bsBUqSIv2qeJw7Kc4g5tj6SLRrosjiwD0L4l5aCzVoNn
	AqpXR5CZC6sHKXbZWxiyp9RcJsHc5JCtWJSWUVqAKB2OHL0Rk35i62WLn4fwtpYilSUh8HLsIdI
	ba2dWzdZqJ79ahq1bDPYKkIqsIOkc11CXTpI8j0WPvBz7Ko/utSjQ6kZ+srmMW7nIarfGH/oe03
	4FJ+juwFHRsbJ4rcwZvANvU5aTu+VG9SiFRn0Cpok7rO+HCj4DpQChi2Kju/36yP2tTBxZkxRqn
	kBDGP
X-Received: by 2002:a05:6000:26c3:b0:4e5:11ba:915e with SMTP id ffacd0b85a97d-4e511ba991amr8382926f8f.43.1797190155446;
        Sun, 13 Dec 2026 11:29:15 -0800 (PST)
Received: from localhost.localdomain (DSL212-235-35-45.bb.netvision.net.il. [212.235.35.45])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d82f1a9sm4998180f8f.59.2026.12.13.11.29.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 11:29:15 -0800 (PST)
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
Subject: [PATCH 1/6] gpiolib: cdev: release the HTE line when its request fails
Date: Sun, 13 Dec 2026 21:29:05 +0200
Message-ID: <20261213192910.2934104-2-eli.gavril@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213192910.2934104-1-eli.gavril@gmail.com>
References: <20261213192910.2934104-1-eli.gavril@gmail.com>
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

hte_edge_setup() does not put the HTE line when hte_request_ts_ns()
fails, and nothing else does: linereq_free() puts only lines whose edge
detection was set up. The line stays taken and every later request for
it fails with -EUSERS.

Put the line when the request fails.

Fixes: b1a92e94560d ("gpiolib: cdev: consolidate edge detector configuration flags")
Signed-off-by: Eli Gavril <eli.gavril@gmail.com>
---
 drivers/gpio/gpiolib-cdev.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/gpio/gpiolib-cdev.c b/drivers/gpio/gpiolib-cdev.c
index 17b6285acb68..efaa6244241d 100644
--- a/drivers/gpio/gpiolib-cdev.c
+++ b/drivers/gpio/gpiolib-cdev.c
@@ -731,8 +731,12 @@ static int hte_edge_setup(struct line *line, u64 eflags)
 	if (ret)
 		return ret;
 
-	return hte_request_ts_ns(hdesc, process_hw_ts, process_hw_ts_thread,
-				 line);
+	ret = hte_request_ts_ns(hdesc, process_hw_ts, process_hw_ts_thread,
+				line);
+	if (ret)
+		hte_ts_put(hdesc);
+
+	return ret;
 }
 
 #else
-- 
2.43.0

