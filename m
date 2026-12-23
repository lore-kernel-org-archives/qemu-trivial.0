Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2EE6606A336
	for <qemu-trivial@archiver.kernel.org>; Wed, 23 Dec 2026 17:35:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DdyndAGr
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-trivial-bounces@nongnu.org>)
	id 1xgQFW-00028O-9M; Wed, 23 Dec 2026 12:35:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <drifabdelmalekmohamedsaid@gmail.com>)
 id 1xgQFH-00026b-2O
 for qemu-trivial@nongnu.org; Wed, 23 Dec 2026 12:35:27 -0500
Received: from mail-ej1-x630.google.com ([2a00:1450:4864:20::630])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <drifabdelmalekmohamedsaid@gmail.com>)
 id 1xgQFE-0001MD-1m
 for qemu-trivial@nongnu.org; Wed, 23 Dec 2026 12:35:21 -0500
Received: by mail-ej1-x630.google.com with SMTP id
 a640c23a62f3a-c59da68672dso323309266b.3
 for <qemu-trivial@nongnu.org>; Wed, 23 Dec 2026 09:35:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798047317; cv=none;
 d=google.com; s=arc-20260327;
 b=MKUxE1m5WtUqVx/6alKCDuBAgZDpkx2VDpYqprrV0bSbZvq2bB/3EOCkXEeJiJ6rFe
 ZL1Ajh3nmgH0DvtrasQXprBxWKDKj/1bIvF+v6xo3dcEorbs8GsWfRQZjg+V5XBQcMoD
 FgfUNjrehtYhS1OYQIc6SN3tQd4u883a/q2LZ0f3PwMhx5aQhGkrVxYBs0zTFOahYtzJ
 2njU2ucy/mwoy4n3Ysnz8MiEYxJBLQQHggg6y8cIovUW3J5tlBzdTQMwbpDEIWhCFkD6
 5J3xgs7Gin65TmT2Z8+BUNwH4Gl0sZko8fK07KuunSGIQ1MADa+9fzjDhhXZBbgA8MN9
 DDuw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=M3P/3uYwH3A7OjZySA8KM/AHhWvmF4E9rlnxrolWnxY=;
 fh=GtVTRCNUyTKCj7yI1ybOUso/e+j0qVsGlUqvhnttLZE=;
 b=LnQ2CZKX8o/6OoVEtK4JWBZcFBzUFwj8ikSN/IDS7+/5uDiDMSc/gVI7v/BCEY0vlo
 RCKGFtVRKAfQsdT6/Dv/pKCrKXlXhjbvWZ6Dqz8SyrXlVV2yK0eO02wYntUEgwDVT+og
 Kib2EQsQ7Zfz6kAiYsGI/ADKXx84kc+Mql9WO6decD3qES76GiVMAL3Q0xaeGw3kJ+xe
 AhvQiN1dZkLb+GqNpKwGGDWoSkdPXTGv/sjv4JhHs2DdxDe3Pn2pCQOqxNNaX4byKMb/
 weu3uLfPtwDY1d1oKOH82LItOGBbhZDnCZBk4G0iluuxG1sel62ViU9C9JIdQO+3N7Ty
 JHGQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798047317; x=1798652117; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=M3P/3uYwH3A7OjZySA8KM/AHhWvmF4E9rlnxrolWnxY=;
 b=DdyndAGrTrXjElCVQoY9upZWqJA/NI5XJzuiU0R+Bdi+wd1gv42eveiv75D1oOsD5r
 z9K0ukkoOggCVrzwfkAZBcJ60UY1q9cyi5MDeuNZW7R/XTbVPCdOD/XCfv+w+uYP2NTv
 NiqG2vt0r1SoP1H5IG9B4e91VYkChv3RHX9/q5/aMi1KIVPJnc8nft8trm4sE+3c2mG7
 azLXU4AcYb0escU4PINlKo8BjuA09NmB/SiWJVrK/GGlPPFRSnYILeJr+UmbEkdj0BDM
 lNISzD8nA87Qli8HeA9r9w4aAH/3t+wRJ5Q20YpzciAbg5itmMJRtL+DIZoZfFawEIf6
 kBkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798047317; x=1798652117;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=M3P/3uYwH3A7OjZySA8KM/AHhWvmF4E9rlnxrolWnxY=;
 b=xGwT8ra5+eSEpzHokeDZjFE8kZ77VBcwh2f7+NodztESTtqJ4az4whl6ie4D+MD4DW
 lbNQFyU7WavkFcPT9pa8gIMhqOyqMxzQ/V+7avnICmLUUKDJNV3QXeuk28rQwzqjqSK/
 6YFTslY1TBeq/An9Ph4xB4y9aVWmzPqsXBChhy8wT5m18/In+i1gNGFx6zOS5gnmbBHj
 NU7MGBM2kk5vQARrl4gBAPNXq5U8WfNp4ly6Z9bO+0kWqqCuQkDbay+Ii1kW1ZLrFMHR
 TNfxyrno5TKUxTHZNUVFO0f0czva3Rhewl/7ayNx8TZ65+ABQyxbqQOGQKm5PYud4ChK
 d27w==
X-Forwarded-Encrypted: i=1;
 AL+hErFWxGQyoBFVVIaqJxl0zY19CeJVlvhBIdYGiYvopHXWCJv763ER/atrn8u2nGGZlE4FdZ37FrzenNMJ1FQ=@nongnu.org
X-Gm-Message-State: AB4q+uGCeJa78UY81kMKKb5+NhFEVMyLQSh5fhM8JdfYo2tOR5jFVBbd
 +dzIlBDEbr2qJwjFNiQx+GRajyaos8tMOG6GiZ1TM0VXbcKm7k0gR2QWl3vit4jH3V60tADSpdm
 /7Dv4EtDFbiznHghA0jtYM27HfcLx0ss=
X-Gm-Gg: AZFdTZdCfcJr3lbQl2+sMz1ymJxycZdfpnXp5BkkRlaT4IgPPQXEcBue9p4Zz2RG4XJ
 AZ9HeTkunjb8uRw77xGKH1FhYGY1ZT0SZzr8ymcTdCkSRxFqrhEz9zgRQUr75HzRFvffpiuek/T
 j9IttCYOgpf9h+2V9VGKZw92m93LDEy68oXzdv/+WgbfEvgU9wTkVZH4iXMIsUrfHfw0SxvpTZ7
 VUX2vx1tpPxtAxvy5sqOiVwYv/ALYxsY1Cs5GJ1m1rtP4IMbxp+oJeSxgbcmQrxRFzXNmUXMIhm
 qUY1PlwmxvZ3N7geu8Gc1eksC/vB4iC5bDijYMN04WKhLwwmOdr+D8PSl6N7Scr+/cmf9Abja+P
 iGrmq7SuOw2eYO0NDOePVUAZtwQxeEh672l9EfyYfxCGnypaBVjYXnsrMhnAiWrfOkSKjd01omW
 dg41YpWbdZ9cS3HVowjwXRUjN+xZiUgOd6hn1NCA==
X-Received: by 2002:a17:907:94d5:b0:c33:923b:ad51 with SMTP id
 a640c23a62f3a-c59ea934c87mr404664366b.45.1798047316769; Wed, 23 Dec 2026
 09:35:16 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203093851.11510-1-drifabdelmalekmohamedsaid@gmail.com>
In-Reply-To: <20261203093851.11510-1-drifabdelmalekmohamedsaid@gmail.com>
From: DRIF ABDELMALEK MOHAMED SAID <drifabdelmalekmohamedsaid@gmail.com>
Date: Wed, 23 Dec 2026 18:35:06 +0100
X-Gm-Features: Aa3M54qSZ4Mq9qVxy5A0E0_aw1z9QFTavoYwhe3ktWmdEhYChUjJHrhJ0Uy-cZQ
Message-ID: <CA+xk8n_cmiH5Ye-tidm+V7mjfD-KKwvZapvgFS4mnOyhfm6K7w@mail.gmail.com>
Subject: Re: [PATCH v2] hw/i386/kvm/xen_evtchn: use lock guards
To: David Woodhouse <dwmw2@infradead.org>, Paul Durrant <paul@xen.org>, 
 Paolo Bonzini <pbonzini@redhat.com>,
 Richard Henderson <richard.henderson@linaro.org>, 
 "Michael S . Tsirkin" <mst@redhat.com>
Cc: qemu-devel@nongnu.org, qemu-trivial@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2a00:1450:4864:20::630;
 envelope-from=drifabdelmalekmohamedsaid@gmail.com;
 helo=mail-ej1-x630.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
X-Spam_action: no action
X-BeenThere: qemu-trivial@nongnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: <qemu-trivial.nongnu.org>
List-Archive: <https://lists.nongnu.org/archive/html/qemu-trivial>
List-Post: <mailto:qemu-trivial@nongnu.org>
List-Help: <mailto:qemu-trivial-request@nongnu.org?subject=help>
List-Subscribe: <https://lists.nongnu.org/mailman/listinfo/qemu-trivial>,
 <mailto:qemu-trivial-request@nongnu.org?subject=subscribe>
Sender: qemu-trivial-bounces+qemu-trivial=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,
Just following up on this patch to see if anyone has had a chance to
review it or if any changes are needed.
Thanks,

