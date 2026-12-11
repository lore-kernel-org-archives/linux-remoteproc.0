Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007698;
	b=i1CNud6ePrTHIa0qllZD+ANq3SIx6bMORAy1UaTe2/LwNIl0JRfrELtx/Wi+zySsTWBf
	 XHncCRun1nl9Qgfxrp33eCxBuXq3NKCegTVqsTdy3GCOxu9uFYaUoxNqa7MPqz1JRJIGG
	 twac5/UG9VniRsQXRA5A3+eXtedtNVRGvI4i3pa0266cVY6I6MO0AFHTd62HEIwJdCeRk
	 1yXxitG1VefD+dcvf8e014HMk3Vw0kHjfAkm93cCWZa7vrMdsE5S7LuAGrKpLEPtF5xdU
	 QbmLgwC86E1Tzi6malkXVH05NqYzlZamIVlM++cXJqmX/oj7UTrkn9kBaUgU5GYrC2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007698;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=eQnJUL72YdkbombFbyUkTSw1hRkMoy53k4uuiDJmSnQ=;
	b=K6OOkJMqk7NX2EgOAYwf1OoTRmoHcetHJ3yXfyViqa52CxKY9LciptCwkNaJVXmoj6Fj
	 8rvlizDHPClMfncnNGh/EJscXPwTiHHISvl+5BhJkPVbAXs9JElXNp4N+OqcZRMtaXQTA
	 m84o/+P7FU5A2X7eP6kpq61F/MOEQOi5JqShEMWYjRPYBj1PywD8OxN7gkrncHJN9MSDH
	 6hqSBK7/4xFqScchVwxOylkL4uSHXGCt8ow8e3iLQCgMZyKzWqMKViTUhrub/EJBjIKAc
	 3xYRPYnAU6IVSRAOYzmewAtsye1wwslokhPg4HSzFxHPconVnog3MOLq/BXDEXX8k/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AHk7qNpP;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F362606A31A
	for <linux-remoteproc@vger.kernel.org>; Fri, 11 Dec 2026 16:48:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F362606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AHk7qNpP
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b86fcbd647so1381216a12.1
        for <linux-remoteproc@vger.kernel.org>; Fri, 11 Dec 2026 08:48:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797007696; x=1797612496; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eQnJUL72YdkbombFbyUkTSw1hRkMoy53k4uuiDJmSnQ=;
        b=AHk7qNpPlpHKAUFDjPUV5tX+DtKY1z5pFgp2QlfGhD76TIrCmpBrlu6sU9K1oCHeMy
         s3OYFohGf+AHgJU4yBXf4/nISIV7Ixqppwtk3RR68apkhf4jE4T5MKsVd8WGcMmXKN3U
         LYfG+5c6wG0c0WdKjJqB8cvvkv8ZFQ9/kD4VsejKg0CjHz17dQiY9QZSIiNvoprJ9MVD
         Ce+Z5Bdy8hPEFSTDaAT8Ru0JlzvtjR7DG0kZyAzyVQki0bTJY8ePk4mLLOVedGAiegl4
         i2tQt4h6M2tdPMBC4sYhIetp/Z69VancGC95zdgQkRj7oO28xMNbu/Azt89EpLCmeHhw
         oeMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007696; x=1797612496;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eQnJUL72YdkbombFbyUkTSw1hRkMoy53k4uuiDJmSnQ=;
        b=rMfWLuU5yZ7bNcxy4Fu3J7ws4m9ZsHJHpwukUgWeMX/U6XANNm1n4nu9jXzGD6J21p
         eSKQn/dSnPY6+mDEYzBrOYw7Gd6EKe+LlZsRkc9+3M3ru0Gh7zd3O49nnyUo+Zenh3DI
         Hze98GsmFpYT8HoDF6JvGZCtlalyXzeJT2dmwcfi4cp+e33mU5h6tF1vH6QrUF4utfnt
         Kllich9kudcnayvhO1/Y+1uX5WUFU1RuqZAopWTkTfYRNQnlG9P+W+xMGGxzcYVdFIkE
         awP38P3OUfvfZe+lNHQ8+81fOlqksSYMixsE26lV50i+lv+8b8bivxP7Nk0Reh1vxAZF
         N5Hw==
X-Forwarded-Encrypted: i=1; AL+hErEFHDZ5usq6o0khK71Q7c3ZcvuQo/wivvEI69KDHcu/UpxrkYSPFQHrrQpfLYy58eANQ+4uSz5qa/CfEJsalW+T@vger.kernel.org
X-Gm-Message-State: AB4q+uG+fRc+eNAQrvkYy3OuUikviB3/lIQ/9wvcPJxC8HCZhV4zFZEt
	tUeyW1cLq8wL/TRRQgIid1iBjtEcpS4nDA7CdFTNg5NNQU3dvY8j/FMu
X-Gm-Gg: AZFdTZdjS0PC0hIN94dgF/WSxnFlkzJL0aD+iKF1Br+xm0sRj+qJ9Whq/rosxoXQi16
	qtACf07fL/XD6BbrDYbAb3OXOaRSFqWFXCRHK5HfSkvnlduGJQUm8uoZhajMc2+80p+1woG7OVw
	daJBBoLVwytahl/zE3uAgVJReyt4OWLw9q7klGqU8Uk7r4Eh8V68PdLADrUeiJY1SwRqpxymBWE
	ypXgFulRLSL885ccz/x4TP99Fe4jxH8kZHRzPWxjG60vBKaZ3nQ9fRfZZzcR4Sd3wV7u4tTD7eS
	eBY4Pz0sTZYQO8VOTGiqW63En1ezSDTYXXCWGqF/apULWl8iDy/hbMfeMla4/XLrrbf9nMvfV73
	lSmV0LfYJr7PNHCVxZZbD+8U982j/oKVvFx8jFlY7py4KWpmNUXaAjcYMiccKg3SU2A9xTKTPLm
	1N+5L8wgPvOB7J32ErVs6S3WA4r+ew0lTyM34wNBvoVbY2N+0T2NkRT9gWfzn3+Wcx4drB8H4lr
	RNIWWHtuTbpmKlLlRObBKKzxlWHzDIEMAmTwRVWhdgsK2DZGX76ugnMk+ZT+rQZPXh1hHhpMm5h
	b37LzLNvGWSd77rPL9svxY9T2xYh4O5xDckAMk63jq1y
X-Received: by 2002:a05:6402:1e89:b0:6bb:1300:89fe with SMTP id 4fb4d7f45d1cf-6c2001c0f51mr1436651a12.11.1797007696132;
        Fri, 11 Dec 2026 08:48:16 -0800 (PST)
Received: from crispy-cucumber.local ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c15deb5568sm864335a12.1.2026.12.11.08.48.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:48:15 -0800 (PST)
From: Erikas Bitovtas <erikas99876@gmail.com>
Date: Fri, 11 Dec 2026 18:48:01 +0200
Subject: [PATCH v4 4/7] soc: qcom: pd-mapper: Add SM7125 support
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-sm7125-samsung-remoteprocs-v4-4-6373edc3cf60@gmail.com>
References: <20261211-sm7125-samsung-remoteprocs-v4-0-6373edc3cf60@gmail.com>
In-Reply-To: <20261211-sm7125-samsung-remoteprocs-v4-0-6373edc3cf60@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, cros-qcom-dts-watchers@chromium.org, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Stephen Boyd <swboyd@chromium.org>, 
 Nikita Travkin <nikita@trvn.ru>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 stable@vger.kernel.org, Erikas Bitovtas <erikas99876@gmail.com>, 
 linux-remoteproc@vger.kernel.org, Vitalii Skorkin <nikroks@mainlining.org>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.15.2

From: Vitalii Skorkin <nikroks@mainlining.org>

SM7125 uses the same protection domains as SC7180. Add it to the list of
supported platforms.

Signed-off-by: Vitalii Skorkin <nikroks@mainlining.org>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
---
 drivers/soc/qcom/qcom_pd_mapper.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/soc/qcom/qcom_pd_mapper.c b/drivers/soc/qcom/qcom_pd_mapper.c
index bd050b02afa9..e76ef3b27b08 100644
--- a/drivers/soc/qcom/qcom_pd_mapper.c
+++ b/drivers/soc/qcom/qcom_pd_mapper.c
@@ -687,6 +687,7 @@ static const struct of_device_id qcom_pdm_domains[] __maybe_unused = {
 	{ .compatible = "qcom,sm6115", .data = sm6115_domains, },
 	{ .compatible = "qcom,sm6125", .data = sm6115_domains, },
 	{ .compatible = "qcom,sm6350", .data = sm6350_domains, },
+	{ .compatible = "qcom,sm7125", .data = sc7180_domains, },
 	{ .compatible = "qcom,sm7150", .data = sm7150_domains, },
 	{ .compatible = "qcom,sm7225", .data = sm6350_domains, },
 	{ .compatible = "qcom,sm7325", .data = sc7280_domains, },

-- 
2.56.1

