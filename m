Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797075153;
	b=H645fdJZULg/q65j02JqCrDlShqIbxF2Z7YMlYmoPtZL4AKD3p30Zs1MvZ7BDYt9Sa+v
	 xjv1o2/XJNXRkNzBpJ85d43yRl7fb55/GZ6fNw7emMUyaZ3EcBJGHzmzB/4gUGqE1f+vD
	 hV4eW6sHn4lWOXZYOERzdIwyogLJAqjKDIfe1JsBE3M1C933EV8I9GbesZtlB8/GT+7zc
	 wDPZhOMpMTvvwP6GDNb7AHkb1r7OqLkf/s+IElgUnQLF7g8N9U02C9x2q2RnwSts7Rix/
	 Jq2ZQQcokd5S6xigyt42jf2qUxzpRm75jQKaf/lrDPXuhIv/M2vfQ9vgr6rxk55rEgw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797075153;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=M3w9kHiLJhwwDUcS60RdHONV76SkoH7sQNa3/kT5cB8=;
	b=A9MDB1hdsZAt5H99WdAwitRNGICfCjLgOTQNVqRWZW85RqfgN430DaV6cc8krWgF7nCW
	 ssFcalXEm9eeMXTzienlpmOgrNzHB5N7AyrmPi6v1KtNjpIAVfTotQmInJepaFeVBTXSv
	 gpfT5cgxbSYODkIUyI4H158ZAGexpGjhkctCbKqrA37x8g48Yd3SY4l52fIzLZ/9ciwtD
	 90WTCQRnvkJhj9Ge7XpfPURwVLQIOsbiI7P3Dxnf8LlP+3xY1hSQWn1WUntJ76HDgrGl6
	 EQI0E2H609/E3nnTz7PhpfRFIA+qNtQfMOf+y2ZM3jrJcXUEk6XTnyJLWr/1QI1hkIQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AlmQGMMl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.180
Received: from mail-lj1-f180.google.com (mail-lj1-f180.google.com [209.85.208.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0D7D606A33C
	for <linux-remoteproc@vger.kernel.org>; Sat, 12 Dec 2026 11:32:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0D7D606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AlmQGMMl
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3b02ef6d3fbso19456081fa.3
        for <linux-remoteproc@vger.kernel.org>; Sat, 12 Dec 2026 03:32:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797075151; cv=none;
        d=google.com; s=arc-20260327;
        b=qAbxmXzi0pp4LqZh2EaLLsgaxNrFDEPnahmbpZ2vCceBHd4To5fRERMz5EDusNrqyr
         7DgkmisZ7Y9GqoOxjA95ChY8IpHRSDxFFHgMEMo+Z88kDg58mewka1dQBrckK4peynNS
         HXLSRGJv/g9ASmGX64XVdWZ6J52AsrPJ/aXpjyov7WpmggPhrMA9+c4fD88ESnFlwZs4
         YeSpRQRkWzy26N98Qq3mf5Ej2df1YYEmhMVM0zGxxh0Tu2NjUf6qQTyqHfhX7RwPGflB
         8I+omaI94DPXaqDxaN7bO2tZ+ELtj/xePeJ9Es6fSTSaFgyNCkZv8yKnZsbOfdgCyRe7
         CIjQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=M3w9kHiLJhwwDUcS60RdHONV76SkoH7sQNa3/kT5cB8=;
        fh=0ocjB3+cEfBRjx7MPgE48im1oU9oPINZf7r1xHh7Uw4=;
        b=Hw5Dw4kakguNkxoWLd9WeN9yD8CZvVfRQlNDhYDuQE9EcNwqA5ZQ5SKhAhaIydwDgY
         R0atOH7wtHAOI7PtP1FQN2xjoQkAIXecZ0Akh74WZUHM7jqCphksRc7gJbTMamDQ45zt
         C7AoniC+HgNKotKioSxva+AR18l76iNi7zh5XydDtKKSMcHN7Hae6DB+sGNk8ox2UFpf
         iZmiZD59z2e7lL3oAJO+FOUy9CPJEphcCU0L6ZrbOqeEeavb2bSbJ4VSno19BxMvpohg
         P+n9RW6pxYzkFwc72MPiF8yMIBLm7fawyvd6A6HiqjgVgfuuwbJjNcxr9+ZYcO0uYgds
         Uyrw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797075151; x=1797679951; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M3w9kHiLJhwwDUcS60RdHONV76SkoH7sQNa3/kT5cB8=;
        b=AlmQGMMlv/+XSM7AdDsMuRcf/7kNyV0g9DWqBm+2ksXXC4HF4P4NzQH/u4Jplpo2pf
         Vc+XRvXsDBIc03Fku82n7BAOmS7OoC2ECc1yBLAqlzYOLxJNDh5zED1iKCKMqSOZBgJu
         Wkqr/Ol4JayeQ4BT2kdT1eRNLPFuaTwyDSMSqUBvIV2SyDxtNcZp1ZqrxuadIZ5AAB/n
         KC6rlQOz6H/L4PqvpXYti1hraqTaUYvWLG0zTNglZEdCIrSEEN77hnEUtHP0yoozOUDq
         xtgNJ25uO23vPazqYKMKHPkqtcSnQ88dKfKP2vyBVn6qEp67ElPXmTYbN1mMj1umgnfq
         /Gjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797075151; x=1797679951;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=M3w9kHiLJhwwDUcS60RdHONV76SkoH7sQNa3/kT5cB8=;
        b=RdDGfv4Oh5WywGY8BMTSS1I4z/5bFFkaW/6s9USzTlgAs0XFXWrjeET3IG6J5De/6n
         FEV1r8oM7is4esp+tK7mfsMJqyMsfW0gdOPBuIiN4Oi5ZgNojtbdHlIJtG2dx6elSqgP
         Sxw0a6CfyktvvoX7h4QJIvqKUn8l68R0qbC+Lo/1l1l4Nnp7TW54syW6nFls43VaR5ob
         Z1lKwCCTnQ91xuoRZIVmz1Vk1ba59Ki66dix/WSnyYFXE+qzioZWYLO0QD3YmWYDZSVA
         dB0RqC/C2qORsaokaVzfvAELA+/PD4/wp1CsgcpvqHrRRAW6XyMGWu7OTMkqkmXssmBw
         fX9A==
X-Forwarded-Encrypted: i=1; AL+hErH0JK1Mi3caSG9LG/WS+hTqjA4jFYy5Qs3zC//z76MdK/fUPo1FYqj5KRyhxV0UY9rJeavzzra70GsqgBoBDraE@vger.kernel.org
X-Gm-Message-State: AB4q+uGQiC9Mv02KyiiK0Qtaa7P1EJn7wwZVboWQYllqSYLCKOAlxZHi
	fziAFa/SikPOLfsdTuIXHWcJstTaO6hcY6biACYx+lWZEcLfEfJUChe4ZJoKdJzpDujRON+Otnr
	tNcJv3jTWAozNAW45rDpJvkPp9jMp1qG5HlruElY=
X-Gm-Gg: AZFdTZeNWe856CjC8rnEclzHL5VRDSR0pCngrJWRhDUZd2ZbIZ7koO4RRErPXNO6NlH
	nXU+bJmw3ojrI4JzGa3cs8h9L01Hu20EfBUWurAw2wZQyNCWh/THJK+WHF52WqXk+afk4dqS9aW
	mNCEPZA5j2w13IM0uz99LEVlDRtkOB8vN7xNHjZU9bpT1NHNMj8xdZDrsA+iwz22uL2Ce4qzpwZ
	n2AaFUDZpW4r/ZZdLtB1kk0UQSKG398dSBAqbtO5dDUGi9hjBkBer3ifZt2k1aUZUbRzdJEnqAz
	pXX7Kv6w7tpPosfyjw/RPpnz7p9swqDGfGkP/NLZ0xGINF0NDsGneFDjeL+MARy/b6tAX6BdHH0
	7X6TnjWAqcj8gfWgNkN98X2p0z+m9IK5Y+pD4Aefx2mI9pt0HieVpd0Uu1pyK
X-Received: by 2002:a05:6512:32d5:b0:5bf:e241:cd4f with SMTP id
 2adb3069b0e04-5c51891fad8mr161723e87.32.1797075150836; Sat, 12 Dec 2026
 03:32:30 -0800 (PST)
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125-sdm660-adsp-proxy-rail-v1-1-b91784c69623@gmail.com> <9450dd2a-f4ac-40fe-a0f4-87d4da19cc36@gmail.com>
In-Reply-To: <9450dd2a-f4ac-40fe-a0f4-87d4da19cc36@gmail.com>
From: Fabricio Akio <fabricioakio@gmail.com>
Date: Sat, 12 Dec 2026 08:31:52 -0300
X-Gm-Features: Aa3M54qe3Ji1QsEo6Y5hsMRg5kB7vJrIHbjO-G4U0bVcYZCxYn8OdmysA5ZYT_8
Message-ID: <CANxzQdEG89aeO4G-K7hvKsJ5YOhy8mK8g3epfF95N9ypG93fOw@mail.gmail.com>
Subject: Re: [PATCH 1/2] remoteproc: qcom: pas: Vote the SDM660 ADSP's power
 domain while it boots
To: Nickolay Goppen <goppennick2004@gmail.com>
Cc: devnull+fabricioakio.gmail.com@kernel.org, abelvesa@kernel.org, 
	alexeymin@minlexx.ru, andersson@kernel.org, conor+dt@kernel.org, 
	devicetree@vger.kernel.org, konradybcio@kernel.org, krzk+dt@kernel.org, 
	linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-remoteproc@vger.kernel.org, lumag@kernel.org, martin.botka1@gmail.com, 
	mathieu.poirier@linaro.org, robh@kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 09, 2026 at 10:44:58AM +0300, Nickolay Goppen wrote:
> I've already added this in my series
> https://lore.kernel.org/linux-arm-msm/20261114-qcom-sdm660-rproc-pmdomain-v1-0-980f956e5154@mainlining.org/T/#m854e5af51a0bfede1a27aae53b9fcdbd1d982682

Sorry, I missed your series. Your patch 1 is the same change and was
sent first, so it should be the one applied; mine can be dropped.

Patch 2 of this series is still needed on top of it: with the driver
voting the node's current RPMPD_VDDCX, the ADSP on my SDM630 phone
still times out on a start after a stop. It starts with RPMPD_SSCCX.

Thanks,
Fabricio
