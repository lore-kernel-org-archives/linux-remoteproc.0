Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214224;
	b=YBBAzvskFCSOGd+0cMinh5+HlObuhKsQt8wydHH2ymE2KGlsIfOmDGMe2ux9m19908sp
	 MCEYPtSiJGRpk8yGs1Vb51CPulrbRBPDCEHVvvg91SHIgHE8Zheu9wG0+manu28pqeg46
	 xc5o0Q6UZwfAkTeLZ+2ZR4vXv1P6UR95kV73KvUjRORI2YYT0ge7FlH5a9l6N8cMJc5Jz
	 krbe+0EGRZsR0YqGYhq0qKMVdt0aFKrHlsFKYXPk4EnxNqHRa9DZrXLDWW0H41Ss5iCWH
	 tyregl0hZkN7/MuII7NhQla9UbFAH/KsfWpFrlUe7visqIh0SgoU0gVKdqJl/c234cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214224;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=rCZsbk3xOvx+GQvvseP+evYUJ2depU+zJGaLq/I2E8Y=;
	b=nOBBYqoRUm+xEg+J2NQCmKUyeVMMCce+jVIMoS3hmPSPOaKu5+26mQ62XhOx2R7+IN8X
	 GoH4B06Gc1fbB5YusJdTaggJUPs8G8FyBp05sqyTOYGSwOSk1u1iHe2QFRGZfSuMoDYfE
	 iULsYasXZHUz3WHI7UirOKJy1OXUYiVn+XgbjALKAPN9MQ1N4pHF+njvi8VFcUQUPn/25
	 wzP2W63V6jHazjpVOCNQHtKRfJU5Bphth5uMew8+NbnIZpyMUBxXDS3g3AEPxOmJPWQ3Q
	 wMR4fjQn6zxKZ9mv24TsthAfnyjXgV9TUqvZMMU07s4SAKp0nz9GOMSXcbjUFVJyIiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="BvwHY/mz";
	arc=none smtp.remote-ip=209.85.161.45
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12FDC606A32D
	for <linux-remoteproc@vger.kernel.org>; Mon, 14 Dec 2026 02:10:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12FDC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BvwHY/mz
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-71ad099391dso1098658eaf.3
        for <linux-remoteproc@vger.kernel.org>; Sun, 13 Dec 2026 18:10:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214223; x=1797819023; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rCZsbk3xOvx+GQvvseP+evYUJ2depU+zJGaLq/I2E8Y=;
        b=BvwHY/mzyRVIJuJsOdNZpHucvtuCGA/IaePXBbsna0hQETRVahkzK2WcwGXEm+GD0J
         N/JUFdVdirArRYuwYgoXSDEy74DvCC02XuRBmP2gndUvr9HJIDAAim2OK6HIt7655PrS
         3EUkePQuZ1Xp+nbFZgaET8MpwNo/YTHxQURw54lTj6lrbut82Evvq0cyDofIlgn/OWEm
         pOaEmfZZZ5kyGq5ePFmcjwIPZZhyt7qvtpkSTPkoInba9hcVLWSEa5IB0H0v+JKo2haC
         cf5xxo6NcSDenSdgVJx3nVXh8XJz4jQVloz7EyipbuDgEzvlTPL8PRoAfJL1y9k5D0Z9
         ktGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214223; x=1797819023;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rCZsbk3xOvx+GQvvseP+evYUJ2depU+zJGaLq/I2E8Y=;
        b=dHtVFTyPHEwT/2e0Gd5vsbdV0NOU+k/DQEmbVf/jkAd0MYn4CopXcMRDGaIRBkifkM
         /H8z9R4P/39g5jWifO99679Fka0u1NdBlshBxACEiEAPGYSs89PZobzEd4xRFZdCWdLp
         lWb1ZnT4u1laaOFECGtaDF4G53C0B7rJgoG6w4PFw8EixVB3aiXUWbBREn/nUuT8x036
         7TYOUAhtEhI3w6RZ6dozBRo1GWvJOMtaFneILtaLOT4veLmXJpmgl6VF3gZ46rojVSVP
         i8MxYqK6ZLizP/wkDQsfowBNVZ7a3MI2mAQaCpiciPAVmulQ0VDJOIlhjSSBV6WzvA7I
         HgNA==
X-Forwarded-Encrypted: i=1; AL+hErFiRl2xSe1hXnKlrg7Eaq5RSaK9vpTnvlWqeqWTiWyVV49nTJVZZB8y+K1UB5Doa2kngABaFhfngZDmlrbmlMhN@vger.kernel.org
X-Gm-Message-State: APuU4Z+iSrXVV/GVyZbpwAkZK0fVFVvD3PjFa67yrv1lUjGcikzVVicF
	Mfw+EpRTQWhWxGSH79PMaf5z1Wc1ZvJhIED+gXUXvlilRtw2q0Nfk6pJ
X-Gm-Gg: AZFdTZfJHes+YsMSoYBvKcdbGRML9xIMSZI5NoSe+F0LdOoSnfvQPmYLJM5P6mXX+or
	GL+1JzKiPbtWZ3yD1v8RFd7lY7fBPsfqS4RTlgJJVVI2HwGS6vN840hjA+QX8Hs7gVWK3XnviHd
	cGqGYnXhNFV2/GTIaiOxrSY1crm9jzHxkw3PbQ7R5hEmjln8f7Nn3ZsWXaIACC+X58EMNRyzhzO
	c59apMJkAhzPJ6ujie6Y/jF2/cHb9mgfSH7FtcuV74w1vUa+uzbnYwbweu7OXg7BfbUbVXFKk63
	u0GfMjoVZpIMLSWy0zop3bmAm7E7pDVIFCOzf6yhsbcZiTA7iH+7fJIEK8kohQyxr5aZvDSXF2x
	7Ra9io9VCKMRuQ2wOB0r7Z65E3XjOO3IttRsT06u23x98oGfwAnilYhwwGMnNm0XUg548lr0ine
	h1bDKeaFLuNCrj0yJCXuj/rPdvbCnOJCOT4Pqe1fCzIzsYvRpiQ94ckxnGL6kl1BXF3fEb8IKWt
	y6ts6UzmBbNw8E4O2G0TksWOuMRugq8/dceuKy1uLhJsGdDgNNz5GMlNZijsDWMEPLwYkOCdNaS
	S8jtsV5OWYqrLy1cRPJhxACOf7qcoVDAOfNPXGF0S2qRFl63LaQf7JDymieQ2UzHUbVaqZHZyJE
	mmeIK5ptFh8DvHz+FW3x1x4rrTRAVkg==
X-Received: by 2002:a05:6820:2903:b0:71c:58fc:2a83 with SMTP id 006d021491bc7-71c5fbc2110mr5669252eaf.17.1797214223079;
        Sun, 13 Dec 2026 18:10:23 -0800 (PST)
Received: from desktop.. (S01063c2d9e67a48e.wp.shawcable.net. [50.70.126.132])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646fd383bbsm4304905a34.11.2026.12.13.18.10.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:10:22 -0800 (PST)
From: Jassi Brar <jassisinghbrar@gmail.com>
To: Ben Levinsky <ben.levinsky@amd.com>
Cc: Mathieu Poirier <mathieu.poirier@linaro.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	michal.simek@amd.com,
	tanmay.shah@amd.com,
	linux-remoteproc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 0/4] Add AMD PL Mailbox and RPMsg support for the AMD BRAM remoteproc
Date: Sun, 13 Dec 2026 21:10:19 -0500
Message-ID: <20261214021019.2367551-1-jassisinghbrar@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203175731.661503-1-ben.levinsky@amd.com>
References: <20261203175731.661503-1-ben.levinsky@amd.com>
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applied to for-next branch, thanks.

[1/4] dt-bindings: mailbox: Add AMD PL Mailbox IP
      commit: 7e476485a652
[2/4] mailbox: Add AMD PL Mailbox soft IP controller
      commit: 002eaebc5cbd

Best regards,
Jassi
