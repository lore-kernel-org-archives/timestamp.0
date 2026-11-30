Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796048683;
	b=YwMXZiBn/oCvSybzTD/v7169gnWefYLK+gYb8ZBmCTPKu6erp9l4bYnE8u+eU/PRK7rI
	 YyopnKuJI71oBYCAHOP20m13P1aQ+EC9jmHuBBYCru4mwN/eFInJWCYPN27w+SBkEanNB
	 1N597fd9Uebrd95tHfcpBRWQ1GyPTCyChoRlbFjyva9ojbTx128OY6hGF8YZR1dA8RdG1
	 gNgvP1v96s4rPDgW7tSr7NUiXGtWeKSi2vlUR3ndbNdFP6nEKCYpnPHoeeWTVSJZBbDAg
	 NrvOS0u0D9sxf8nZ8YNwknnMof1uFzVGaUdcQaAButAUNAId0xioJTCKv9IhEOGe1Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796048683;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oGyI3mjCRJl4Ncgy66VcflEEZY1ngHdfWzboDiG0l+Y=;
	b=eRqulnvK0ytJx8P4SQ6UF7SxUU1oQrX8wgl0WQeyrbUZv4n1flMdMy4C1/G5jGhyDgIc
	 pzcRkBHLGsaiq19p3vNHOoUhaw04NosAEmCvMaQwOAEzXBZ1drSZtMubiBUQiETeJMsbe
	 myLRSeiiZ26NNUiHVdMd36rNaa23LSQ4yMZbQVsxMijdBBkFnY953Wuhj5N0hiPm1miy/
	 UTP/Wvn63w1nQnMVOtrgEp6inBVPUtQTbZcjW2U8CCDgkgwprVKE/zVEqmebZxfjt5llp
	 oQPeMDYgKDthahGRRmmtZGSXsGHK2rpFfy+ixH6dtGG3k4njKX+VOzqLvRp7M9Jqaig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yFFVxIk+;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A3E3606A31C
	for <timestamp@lists.linux.dev>; Mon, 30 Nov 2026 14:24:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A3E3606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yFFVxIk+
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so87863905e9.1
        for <timestamp@lists.linux.dev>; Mon, 30 Nov 2026 06:24:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796048681; x=1796653481; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oGyI3mjCRJl4Ncgy66VcflEEZY1ngHdfWzboDiG0l+Y=;
        b=yFFVxIk+iH470WLOK+tBivGnMzCe2At6et54axhzNxJfs8AKfE1TtPFiqUsrYf7KaH
         5mtW6LHKivFRMI2NIN+NMvxQIWzb8IUJDTDVetF5dPpAH9SDuG8RQ4Xuf04myyN+f5Zw
         m/BDg4ksakV/bo+rOz806Dra23AnriXadzoOWNkbiwptGm0k7iMy2IMFHFwdBvduLNZS
         R+XJMJYnhrgm+T2jgq/mv8Ok31tZKD3JfV6cHhz7T0P7ryYXgTViW0vbc4ZgkmByDGqp
         MGMlcoLGlDBod/rL8h/O1TQ9ItdbasFOeCrHWJrmKxBG4eSjKl7r3y7IbHkOasrxVTXr
         a5QA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796048681; x=1796653481;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oGyI3mjCRJl4Ncgy66VcflEEZY1ngHdfWzboDiG0l+Y=;
        b=asBL1q6c8v+slEHucao4KfBvo0Sla2Vv6FlQtVs6tAVvIqwd9jjh6F5fpkuat9rg0+
         MfpXc0OBzLxzcqjbfN8dZYfe7Y32UtAtK8h736hBZU8b/2qCm3NK/DUQEbM0UGmmglJt
         NZucNoUfFNaM8H0yHts+MONKof05rnBirWs8wvnaFl0/Pj9EKmrTPo4MirQqSZ0rhXpk
         uUa14ompJEFq6oTl6AlrBXInNNJLoA995s4r+mGUte2zrVqYnOGVgqe/zH4LUoPG+4lB
         VLo3xIlw38B9DDHbOThUGdyvsS1RC8figU+sXwWCrlP0O46DuQ8ggeGPDMA+5iL7tZtP
         +4oA==
X-Forwarded-Encrypted: i=1; AL+hErE7rr/nBODlVImFco07WBEL1kmk3m6erXLyi3wa8at0Y8f9FEec2Dujvl/idz8lwQKZQ1Ahoe8vKy8=@lists.linux.dev
X-Gm-Message-State: APuU4Z9WiKaukfRvsJbkirO4ORAoXBhIIERO/XK3fTNv6w75dwjQQil5
	dK53XRBnlFloSqepNAB0qHeyB0IPTVqM7BeUotbVGwSUVciOjWqa2dCH
X-Gm-Gg: AZFdTZeKIz3yD4+jj32uRQywSQIDAZODCQL7HCB3Z5z6p45Ue189FdOzRVvRY4cqr1i
	3KqSjQf6H6I35U/nSDeDB3oGkLvLhVbuY3CXeXpIj17VSEs22zy7R0O+2MwOptG3Icl63u/dfi9
	fE6K6EzY/0IKf2E46Kh+jJSxDEIjEIjUoi8MpmrKi1NksAuyoDcIPE3Cc9v1NvR+Tkr6iopgYIL
	z/7gYMbaigWLXhYl7F4Jo6zBXCp0Vz1+TtFIxgOsjNefptEYCs/QXPS1PDt5faDiidLHiF0QQ0x
	OzOXgK0CO1myiTH1K0pF1YJrZAZagqo9pb0Px/FtVXBYrvj0PTtE5uefBfvzHD+Hkl6/fkHzHQw
	WYHrvBM9QFPkSTUWm6WUk3SY1KIzN1z+tJ72SSefrhsyW133H00StKRZcdqjivqEiXtXi2I06PS
	KcLfAWizpqJ2/BQbRHkc9+jHpliEj1QYmiVMVIYofJDh6cxhOUL5acF8bDr5dpMCbVRHBap3XxL
	zEQd+w/GbtqaHusxMOgDPuipIwUGjCeu/VZCcQ/VgTAa99+VxE72s9xePx/brTmhwfA9qCQrgAv
	KeqMdinsXi6obFLwfM3r5UJzLxS3l4PEiJNLYP1AVBkrpSAZtF3P2KPlajhTG/Q=
X-Received: by 2002:a05:600c:5303:b0:4ba:495c:2f5d with SMTP id 5b1f17b1804b1-4bb8880767amr619024695e9.9.1796048681328;
        Mon, 30 Nov 2026 06:24:41 -0800 (PST)
Received: from localhost.localdomain ([104.28.180.169])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c4353d6sm62407055f8f.56.2026.11.30.06.24.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:24:41 -0800 (PST)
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
	timestamp@lists.linux.dev,
	linux-gpio@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-api@vger.kernel.org
Subject: [PATCH 1/3] hte: add CLOCK_REALTIME-correlated timestamp to hte_ts_data
Date: Mon, 30 Nov 2026 16:24:33 +0200
Message-ID: <20261130142435.1292201-2-eli.gavril@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130142435.1292201-1-eli.gavril@gmail.com>
References: <20261130142435.1292201-1-eli.gavril@gmail.com>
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

HTE providers report timestamps in their own counter's epoch, which
consumers cannot convert to wall-clock time. Add an optional
realtime_ns field for the timestamp correlated to CLOCK_REALTIME;
providers that cannot provide it leave it 0.

struct hte_ts_data is allocated and used only inside the kernel, so
the user-space ABI does not change.

Signed-off-by: Eli Gavril <eli.gavril@gmail.com>
---
 include/linux/hte.h | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/include/linux/hte.h b/include/linux/hte.h
index 8289055061ab..076ad0a4ba84 100644
--- a/include/linux/hte.h
+++ b/include/linux/hte.h
@@ -44,11 +44,14 @@ enum hte_return {
  * @seq: Sequence counter of the timestamps.
  * @raw_level: Level of the line at the timestamp if provider supports it,
  * -1 otherwise.
+ * @realtime_ns: Event time correlated to CLOCK_REALTIME in nanoseconds if the
+ * provider supports it, 0 otherwise.
  */
 struct hte_ts_data {
 	u64 tsc;
 	u64 seq;
 	int raw_level;
+	u64 realtime_ns;
 };
 
 /**
-- 
2.43.0

