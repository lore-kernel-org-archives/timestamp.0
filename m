Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797190294;
	b=J8IWwy3Z1vENX42eXTt1npjy+zslYD8Zc11r9SuBcpWgPx3hO6KGWC4Gi5H9JW8sVcjv
	 OVSeckXU5+5EaRizCla7PGnfGEpLCifMzUNdIZBbB5K/boWR/lW+bYa5ZxG6SEJFUmzx5
	 RXwu0SVcGW+gHHBiovN8FqrHPNweklq5S+0HmTfcfHYjvAEUA5cN1/sCPX3LGSgHAGQkh
	 IXVVRdZGsokk8lT9gNclUO95J559Caj1KPnbXKx373GFtNoEV1ArYxUv/Dn3UtWTD5Mfz
	 FugtqDk+qhuMR321bJFCaZLMeCzEnyf90o/G//yw8Ax5dSgS+DJEUcIKEMEsCnifp9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797190294;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=g5F4R2vHNrn4ETa/RfSs7Zp3CY4kYUz8TuBu4FqSrBQ=;
	b=BiQtNakQgGGG7OdZlqLDL2RNKaeV/DHUX8xMYATXwvVosdGbPsvNpBVEtRmgmtKpMvds
	 h3bg/lLbhKDq5nTcF5z6eeK9vBzUGOSsknmFsXzN1HiODtbUTqPfTSpPTQDcthD4JAMsg
	 T2kOB7cR31nnHZDXWiahKO6YRH63D8nXY7aZr8RIa/XpksM6XsKH1h3yaHmh8craE36XY
	 MRpEEUeupy7T8e8UOdsz/jGgmr+t8Ay+dxyAemIrC3bO/e6W9WO3HYq0sqChqODet8J7E
	 YMWz/4U1d629OwmddTjt1Cj6mPDPS3ZcRDLakUK9KD8p3KevKZg8RauPqS7vQukcpOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aQ8FBx7t;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 116F7606A33B
	for <timestamp@lists.linux.dev>; Sun, 13 Dec 2026 19:31:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 116F7606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aQ8FBx7t
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd829e7984so1552465e9.0
        for <timestamp@lists.linux.dev>; Sun, 13 Dec 2026 11:31:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797190292; x=1797795092; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g5F4R2vHNrn4ETa/RfSs7Zp3CY4kYUz8TuBu4FqSrBQ=;
        b=aQ8FBx7tCgITDXbiscqyIJOi2hOy+Tt+JKLnJDboEAP678eexHnrQe1r7x3tajkvDn
         cdNYgXP/MMD/CE7q4A99+3Qzc6szF8LcaWBxOTkrcFRkfZZ6NnWjMpPvCgNTLOkINxgR
         n080L01YA7s+BEygrYO3gexHv61qkizxVUmvYJpsjGKBcZWE3izZHcZPHO/HATl0c4jB
         +gn0xpTHfQivJGkJ7vc8TNevyvla/0WqZEtrnocH1EDKnS5YCg/KdaVJsww5e05LpEIW
         4LdveV9i62jk6xDoXIJTFNnPKj56HywWDhTNcJcNqh8LROBO9nsYeoT958quN58W90SJ
         CMpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797190292; x=1797795092;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=g5F4R2vHNrn4ETa/RfSs7Zp3CY4kYUz8TuBu4FqSrBQ=;
        b=OQXpdItMnV9kTWDWi0qj+ibnXKwM2sGcifY+tbLCXec6eUStcUKbZ9a+qwpn23SmuC
         K0teNpTZYfE9M0C3ysVbzPz6Fla9IerZ9Bqx5W+J9Xb5Dxi2w+NPlceuzZXTZ7TnVKoQ
         FRTFMvyteNpQ4h7Olx/n5/YxaiBQVdbveAIgyq/dT2SO0+Oyxy/9CeEAMQTkJNklo+FE
         kZkN3ZQ7uLakEkhlPhVqZ4DhNp9KS+R4e6HaMPF3u/v4tX+U15pNFSfav/ONzv9f2Nn0
         +y0CTfAtBAy65EJUDPo6/s66qxTizIgSEPpvSqoKr3zyBcxv9hyq4KA1qGZNxgAllE43
         Olpg==
X-Forwarded-Encrypted: i=1; AL+hErEa0fhl9KajFx2TGxgu0oZeSNJu0/JN3KLhV3rvtdb51tS1QoLpetV9emBFaS5q02bvXdnyKdMW1PQ=@lists.linux.dev
X-Gm-Message-State: APuU4Z8AwxLb4CACrmmfHhohF1Pe2jUsm/8PxLHex+k2ME2yBBeI9yHW
	WymLoGT+XVvKzV3wWxVghrhucz/i/geEy/yxsgG40IORyC0QYDNaM8BY
X-Gm-Gg: AZFdTZe1vv75jrzg+/fzMH0Ob554CZ9nz3UE3LG9QMIYt4tA5LhcGyF33hsPhvGM+7U
	tjszzEyvSQWJ7pvgL5IOLgUfSR5O3bui43EjGhwZaLPxiN7dSPwhXYrXIZ/Yco8nwm03y1qLtHA
	RTC4EmXgnS4/SVt1yX38JIIQuChAm1X9PzG2cHLnc2q0asBlDboeS3w4tmMnuZWjdixvHYL6FpH
	1voZjIOwhdQRmU0gj1FchY1NWJXNo30j0qCnvKuQhbNXZtwu06ZdQwgUxj4qK4PppB2meMUY3rz
	WZqTok9/oL9uZGm+tcqamedtJK+3XRS6lU4Cn6/gEdarQNTQstkOk81iTMAxKvveqv9f96T8kYE
	Ux1ZL64v7dtvJj82LCH6jVhP1G0XiOjTfhcZNyHd8E1Zkh3ovjEoeEp/a4MSp55CbiNPN92hhJ8
	Iddggz/IkRIs4mckp6CZAvaz10alshrr3q21z/NKpPZUjKeX7r/wrDnGcVHVLBw8lEUdvj6/5J+
	pSBTXQQ+qF1y80HOBEct8S/1c9q+epLJ0Yc+XnYT0A/wFLlj923uuyVfU86pzs0icr50u5krxDz
	/JXpzFQjY9X2c6sOiwVKI/JU9ilqzzsJx2ws8kGOPtunUiR/UHeTGqc0C7G/uulakjHy+33wP4Z
	mtbInYA==
X-Received: by 2002:a05:600c:1396:b0:4bb:5345:606b with SMTP id 5b1f17b1804b1-4bc34d5ff0dmr92075665e9.31.1797190292356;
        Sun, 13 Dec 2026 11:31:32 -0800 (PST)
Received: from localhost.localdomain (DSL212-235-35-45.bb.netvision.net.il. [212.235.35.45])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28aef2adsm133560905e9.4.2026.12.13.11.31.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 11:31:31 -0800 (PST)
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
Subject: [PATCH v2 1/4] hte: rename edge_flags to flags
Date: Sun, 13 Dec 2026 21:31:24 +0200
Message-ID: <20261213193127.2934478-2-eli.gavril@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213193127.2934478-1-eli.gavril@gmail.com>
References: <20261213193127.2934478-1-eli.gavril@gmail.com>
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

The line attribute flags hold only edge flags today. Rename them, and
enum hte_edge, so that flags which are not about edges can be added.

No functional change.

Signed-off-by: Eli Gavril <eli.gavril@gmail.com>
---
 drivers/hte/hte-tegra194.c |  4 ++--
 drivers/hte/hte.c          |  6 +++---
 include/linux/hte.h        | 12 ++++++------
 3 files changed, 11 insertions(+), 11 deletions(-)

diff --git a/drivers/hte/hte-tegra194.c b/drivers/hte/hte-tegra194.c
index 8d5a803075f9..a2d17590400f 100644
--- a/drivers/hte/hte-tegra194.c
+++ b/drivers/hte/hte-tegra194.c
@@ -671,12 +671,12 @@ static int tegra_hte_request(struct hte_chip *chip, struct hte_ts_desc *desc,
 			return -EINVAL;
 
 		ret = gpiod_enable_hw_timestamp_ns(attr->line_data,
-						   attr->edge_flags);
+						   attr->flags);
 		if (ret)
 			return ret;
 
 		gs->line_data[line_id].data = attr->line_data;
-		gs->line_data[line_id].flags = attr->edge_flags;
+		gs->line_data[line_id].flags = attr->flags;
 	}
 
 	return tegra_hte_en_dis_common(chip, line_id, true);
diff --git a/drivers/hte/hte.c b/drivers/hte/hte.c
index 91ad2492d8c8..0a11feaa7b8d 100644
--- a/drivers/hte/hte.c
+++ b/drivers/hte/hte.c
@@ -726,7 +726,7 @@ EXPORT_SYMBOL_GPL(devm_hte_request_ts_ns);
  *
  * @desc: Pre-allocated timestamp descriptor.
  * @line_id: line id.
- * @edge_flags: edge flags related to line_id.
+ * @flags: line flags related to line_id, &enum hte_flag.
  * @name: name of the line.
  * @data: line data related to line_id.
  *
@@ -734,14 +734,14 @@ EXPORT_SYMBOL_GPL(devm_hte_request_ts_ns);
  * Returns: 0 on success or negative error code for the failure.
  */
 int hte_init_line_attr(struct hte_ts_desc *desc, u32 line_id,
-		       unsigned long edge_flags, const char *name, void *data)
+		       unsigned long flags, const char *name, void *data)
 {
 	if (!desc)
 		return -EINVAL;
 
 	memset(&desc->attr, 0, sizeof(desc->attr));
 
-	desc->attr.edge_flags = edge_flags;
+	desc->attr.flags = flags;
 	desc->attr.line_id = line_id;
 	desc->attr.line_data = data;
 	if (name) {
diff --git a/include/linux/hte.h b/include/linux/hte.h
index 8289055061ab..1fcc293fb054 100644
--- a/include/linux/hte.h
+++ b/include/linux/hte.h
@@ -10,7 +10,7 @@ struct hte_device;
 struct of_phandle_args;
 
 /**
- * enum hte_edge - HTE line edge flags.
+ * enum hte_flag - HTE line flags.
  *
  * @HTE_EDGE_NO_SETUP: No edge setup. In this case consumer will setup edges,
  * for example during request irq call.
@@ -18,7 +18,7 @@ struct of_phandle_args;
  * @HTE_FALLING_EDGE_TS: Falling edge.
  *
  */
-enum hte_edge {
+enum hte_flag {
 	HTE_EDGE_NO_SETUP = 1U << 0,
 	HTE_RISING_EDGE_TS = 1U << 1,
 	HTE_FALLING_EDGE_TS = 1U << 2,
@@ -89,7 +89,7 @@ typedef enum hte_return (*hte_ts_sec_cb_t)(void *data);
  *
  * @line_id: The logical ID understood by the consumers and providers.
  * @line_data: Line data related to line_id.
- * @edge_flags: Edge setup flags.
+ * @flags: Line flags, &enum hte_flag.
  * @name: Descriptive name of the entity that is being monitored for the
  * hardware timestamping. If null, HTE core will construct the name.
  *
@@ -97,7 +97,7 @@ typedef enum hte_return (*hte_ts_sec_cb_t)(void *data);
 struct hte_line_attr {
 	u32 line_id;
 	void *line_data;
-	unsigned long edge_flags;
+	unsigned long flags;
 	const char *name;
 };
 
@@ -186,7 +186,7 @@ int hte_push_ts_ns(const struct hte_chip *chip, u32 xlated_id,
 
 /* HTE APIs for the consumers */
 int hte_init_line_attr(struct hte_ts_desc *desc, u32 line_id,
-		       unsigned long edge_flags, const char *name,
+		       unsigned long flags, const char *name,
 		       void *data);
 int hte_ts_get(struct device *dev, struct hte_ts_desc *desc, int index);
 int hte_ts_put(struct hte_ts_desc *desc);
@@ -214,7 +214,7 @@ static inline int hte_push_ts_ns(const struct hte_chip *chip,
 }
 
 static inline int hte_init_line_attr(struct hte_ts_desc *desc, u32 line_id,
-				     unsigned long edge_flags,
+				     unsigned long flags,
 				     const char *name, void *data)
 {
 	return -EOPNOTSUPP;
-- 
2.43.0

