Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007696;
	b=qb0+tL3IgLMcJm13QfOSExFJbHsyqzeJiV+3EWZd0/SUy1YNOExL0+5VIuka1sByo5DC
	 f7SJBqYdtXnQrzJ5w0U8RbgfoFnVp3DW7WeNEzfnlyHdzPK+eY1tpxLi0GsqHP5INoFJJ
	 AKRddF9PSk5AUyuV5CiYhbo+98n+FZFe0JEUqjklmW1YP+LwVdP4ddyr69RKcYmI4f0IQ
	 QkYbDwfMOoJzVJ4ZiJk5TYzQmKGv58zd/CG5JrBIFdXM34Px2BHzDJ72uN2pV52+/v9zs
	 HY0w9pOV0oGKZPu/rroyzD0EG/CkEBtJCOr/HK+UM0AP4oAwRkoCi7OiFJcAP5K6v3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007696;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=6sOimunsUyanhaE3IdMCKtfUz1LXmL/yDry/3GEYSBk=;
	b=GV6iwKtQ30q9qRZEg6ItcAM2Pao2niZcvvh9+PEbNNn7FekacBvQZjnzEi9jDWJ7lNH/
	 pNT2FeWGOwxFlbhKuJSh8uSM1b/XKRedT+R4hmmagTFcP3UwZbk3Yogf1OOFL1rXsIGD1
	 zcG5ZRvf9EXGCmxXgaKmG2RwqqkeLDWqSrAs+OTS0xzsxbLUmkf6yFvgZoOxD7o5zeyvz
	 RqxYHm2RBCaGG1WWCGqv94EboOptrF/8t3bl7iivm/E5qMYc+zUQoKg7J+JhiMyR6Ect4
	 oWU6kT9zv62xIx8vizrzkhTPsxoWGW1+a30327ynNIegOjBGa7LWs1H3CqRsUwpFjfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JSSz1ESZ;
	arc=none smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19685606A329
	for <linux-remoteproc@vger.kernel.org>; Fri, 11 Dec 2026 16:48:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19685606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JSSz1ESZ
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6a642495d81so1827694a12.2
        for <linux-remoteproc@vger.kernel.org>; Fri, 11 Dec 2026 08:48:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797007694; x=1797612494; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6sOimunsUyanhaE3IdMCKtfUz1LXmL/yDry/3GEYSBk=;
        b=JSSz1ESZgbopAHCZRWKL93KY65urSDgkOrjzhXjWV70erpfL8BC7SP4qyBdiYHjcfi
         2IjGMv6KH/7a89ggwMLO7EVbcm2Whoc3G2aNbQ6O8hlio2n1RsX8VDk6ehnr9VdI+Rxp
         qmzCXIFwGck+cz4AMjVTc4Znx9Gl3FlXhimy2izvWYVA6Llkf76Q8lif2uaxi+LeNCi7
         7fVuHivCUJbfRJv18sueWJN+tv/Oqb63S9FfZIwO4lpzHRayMkhIO7Vp0opIykfaYQX/
         Cbwe6w3soDSAm+v8q4U1YzL/uhCsnmqPdRDnJSxS9rDh4G0ncmVzFF3DRnCdMqMPOH5W
         ie0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007694; x=1797612494;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6sOimunsUyanhaE3IdMCKtfUz1LXmL/yDry/3GEYSBk=;
        b=eQGJCREbHxamC+FO4p37tjbbIIy8PG/5op5fdIys3kTMppG/GeqYCoRP1ZiB7QuyCJ
         bMQMSW+tcB9USgp+82eDKfv3QP2K16DUpNbo8MXVmY7+vrslHKJcTt9UH9TrRNsySbpJ
         9M17t8RSRe2KzYAWiSkHdsN9KcwQJwVZKobYrs63ccNMzIy3ny6IB/m0qiwFcYfvXiV2
         G9YfUyZWlHHyn5bbJnuAEgiA62SIun/vGso8bByj/WQqEQS48eA5h9QqYsrEKffP2ZLf
         5ynwWpVVDvrq3X5uBe/fJRBZO5JPTpXF7t0/4/I/w/k6osKohzIQH0nvxNebUAtAjUS3
         GXlw==
X-Forwarded-Encrypted: i=1; AL+hErF4aOB7mK6knTqJKY73mXv1tzmND0LkC0PYzQ0xjlYddC2Z1bIVbW6Pr3MSo1VyhkonMHK9820ShWlmX55LZmtw@vger.kernel.org
X-Gm-Message-State: AB4q+uH451jgE+hYBs/XrbOJp0V/f7eiebCMrGLN/rvXaUAFTILCuW3K
	4SXLMeZr6zoENIpDFlhUC+aEMAcjZQyUoOcVoshNbYIFIGPn+DMs/u2FaS5/YkmX
X-Gm-Gg: AZFdTZdtB1JeUsMwM3vXztPQJxo3rfSHet4vjt2XIPOAhEWaoDOk3swBDBZuy93ChNv
	L8J1DmZblmQB6ZDex5qXB+H0eN94cTlRkuCQfw+1ukI4xGAgdOA1vyXZ/8b4e9MD0dTYBC0oN1l
	ZZQcwfZVAy4awfCbowqSVAfX1kOdNZuneZXAzVrk89LpNOJfMwRlgJVhqAdacm/okFwce7+bsvN
	t3mHXcA/GsZfCgvN1rEhJ5032ZVbVP9+mC5qGma3hWMeV8tYGqLJj/PjMF9InhUBcnKqoYz60FM
	AwdqKKa47cZi4fuy22UJhOAC3c2/FWIUJL4lBQWjhHJT5JR7lYB5umbv3q0SswPJo/SykB4fbkB
	Vuhq5th41nsD5LqVCENwhAGwPiKjsNGEZu4BtV6RxvGjaHJ2md8OHjBAGGRaKlyk7OLZbYI4WNz
	wjpMuW/vigebK7VCNQI1gdewyx9lk68Xx6YOyz/dO4e8XjeG4L4L7/6SHPg9pXLb5Lvgrf3KtuG
	lmUj4tLWE6Cd6rJlzagibnu4iseNGjQHrz1j6g3dsH6NDYLj+hMFRcFS1IAaVIPr+cjF8sp7k/r
	XX3f/Ojw+nL+HybePAWJRbyqGVoiXMO8MlTpnHAuJ2D0hbi6xPyZA1IOE3SdqBTc
X-Received: by 2002:a05:6402:2808:b0:6bd:78a:2fdc with SMTP id 4fb4d7f45d1cf-6c168d61654mr2325922a12.5.1797007694550;
        Fri, 11 Dec 2026 08:48:14 -0800 (PST)
Received: from crispy-cucumber.local ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c15deb5568sm864335a12.1.2026.12.11.08.48.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:48:13 -0800 (PST)
From: Erikas Bitovtas <erikas99876@gmail.com>
Date: Fri, 11 Dec 2026 18:48:00 +0200
Subject: [PATCH v4 3/7] soc: qcom: pd-mapper: Add CDSP domain to SC7180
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
Message-Id: <20261211-sm7125-samsung-remoteprocs-v4-3-6373edc3cf60@gmail.com>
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

Add CDSP protection domain for SC7180.

Signed-off-by: Vitalii Skorkin <nikroks@mainlining.org>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
---
 drivers/soc/qcom/qcom_pd_mapper.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/soc/qcom/qcom_pd_mapper.c b/drivers/soc/qcom/qcom_pd_mapper.c
index 9e2e7c8cf943..bd050b02afa9 100644
--- a/drivers/soc/qcom/qcom_pd_mapper.c
+++ b/drivers/soc/qcom/qcom_pd_mapper.c
@@ -486,6 +486,7 @@ static const struct qcom_pdm_domain_data *sc7180_domains[] = {
 	&adsp_audio_pd,
 	&adsp_root_pd_pdr,
 	&adsp_sensor_pd,
+	&cdsp_root_pd,
 	&mpss_root_pd_gps_pdr,
 	&mpss_wlan_pd,
 	NULL,

-- 
2.56.1

